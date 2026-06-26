From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firewalld-gui: gui and applet not opening due to missing python libs
Date: Fri, 26 Jun 2026 14:20:52 +0000
Message-ID: <535350.c4810440828@nixpkgs.nixlore.dev>
In-Reply-To: <535350@nixpkgs.nixlore.dev>
References: <535350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/535350#issuecomment-4810440828
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also the LLM analysis doesn't seem right.  The root cause is probably that `gobject-introspection` setup hook won't run at all if it's in buildInputs.
