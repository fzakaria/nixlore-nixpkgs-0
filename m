From: "vbrandl" <vbrandl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-serve: Can't locate Nix/Config.pm in @INC (you may need to install the Nix::Config module)
Date: Fri, 04 Dec 2026 16:57:33 +0000
Message-ID: <596437.c7418215661@nixpkgs.nixlore.dev>
In-Reply-To: <596437@nixpkgs.nixlore.dev>
References: <596437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/596437#issuecomment-7418215661
X-GitHub-Login: vbrandl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While this doesn't fix the problem with nix-serve itself, you can switch to the Haskell implementation `nix-serve-ng` instead. That way, the `nix-serve` services works again: `services.nix-serve.package = pkgs.nix-serve-ng;`
