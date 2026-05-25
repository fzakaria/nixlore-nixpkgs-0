From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.lrexlib-pcre2: init at 2.9.2-1
Date: Mon, 25 May 2026 19:30:38 +0000
Message-ID: <524143.rc3299684250@nixpkgs.nixlore.dev>
In-Reply-To: <524143.patch.b344ee4e9a72@nixpkgs.nixlore.dev>
References: <524143@nixpkgs.nixlore.dev> <524143.patch.b344ee4e9a72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524143#discussion_r3299684250
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
> @@ -1807,6 +1807,43 @@ final: prev: {
> [...]
> +      };
> +
> +      disabled = luaOlder "5.1";
> +
> +      meta = {
> +        homepage = "https://github.com/rrthomas/lrexlib";
> +        maintainers = with lib.maintainers; [ wishstudio ];
> +        license.fullName = "MIT/X11";

todo: Looks like this needs a rebase. The luarocks package updater no longer generates `license.fullName`:

- #523736
