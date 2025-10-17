From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: luaPackages.lux-lua: not added to `LUA_CPATH` when used with `withPackages`
Date: Fri, 17 Oct 2025 05:17:52 +0000
Message-ID: <452815.c3413926578@nixpkgs.nixlore.dev>
In-Reply-To: <452815@nixpkgs.nixlore.dev>
References: <452815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/452815#issuecomment-3413926578
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> in my experience installing lux-lua via nix will print the warning 100% of the time.

It doesn't if you enter a devShell (`nix develop`) with both lux-lua and pkg-config.
