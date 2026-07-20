From: "andrewzah" <andrewzah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nushell: mv plugins under by-name/, add nushell.withPlugins via makeBinaryWrapper, add nixos nushell module
Date: Mon, 20 Jul 2026 11:32:50 +0000
Message-ID: <543446.c5021758405@nixpkgs.nixlore.dev>
In-Reply-To: <543446@nixpkgs.nixlore.dev>
References: <543446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543446#issuecomment-5021758405
X-GitHub-Login: andrewzah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the most correct solution that services all uses cases would be to implement both approaches, have `programs.nushell` module implementing plugin registration for login shells and have a wrapped package for devShells/nix-shell scripts.

@Yethal This sounds good, I restructured the PR accordingly. `nushell.withPlugins` uses `makeBinaryWrapper`, while `programs.nushell.{enable,plugins}` uses a vendor autoload.
