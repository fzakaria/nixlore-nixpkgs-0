From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: the 64-bit client can't start games
Date: Mon, 20 Apr 2026 14:38:38 +0000
Message-ID: <505824.c4281758653@nixpkgs.nixlore.dev>
In-Reply-To: <505824@nixpkgs.nixlore.dev>
References: <505824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505824#issuecomment-4281758653
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove `extraLibraries`.  That's definitely a mistake. Also, this is NOT how you set stateVersion.
