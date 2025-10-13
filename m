From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa: `wayland-client` linked in executable is incompatible with Mesa driver in NixOS
Date: Mon, 13 Oct 2025 20:06:53 +0000
Message-ID: <451770.c3398906910@nixpkgs.nixlore.dev>
In-Reply-To: <451770@nixpkgs.nixlore.dev>
References: <451770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/451770#issuecomment-3398906910
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is a known ABI break in upstream libwayland. Nothing we can do here, really.
