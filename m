From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: incus: missing incus-agent.exe
Date: Thu, 25 Sep 2025 17:20:56 +0000
Message-ID: <446091.c3335159599@nixpkgs.nixlore.dev>
In-Reply-To: <446091@nixpkgs.nixlore.dev>
References: <446091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/446091#issuecomment-3335159599
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on [this line](https://github.com/NixOS/nixpkgs/blob/e643668fd71b949c53f8626614b21ff71a07379d/pkgs/by-name/in/incus/generic.nix#L118) and [this line](https://github.com/lxc/incus/blob/1e88aa51e27d222bf1a61649c3684624530978c8/Makefile#L49), I think simply replacing `make incus-agent` with the build command from the action you provided should be reasonable. My only concern is whether this might introduce compatibility issues or if I may have overlooked some details in the `incus` build process. That said, I’m willing to give it a try and run some tests.
