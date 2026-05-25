From: "wishstudio" <wishstudio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.lrexlib-pcre2: init at 2.9.2-1
Date: Mon, 25 May 2026 19:45:05 +0000
Message-ID: <524143.rc3299726973@nixpkgs.nixlore.dev>
In-Reply-To: <524143.rc3299684250@nixpkgs.nixlore.dev>
References: <524143@nixpkgs.nixlore.dev> <524143.rc3299684250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524143#discussion_r3299726973
X-GitHub-Login: wishstudio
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

It seems the `MIT/X11` license string isn't normalized yet by the updater. For the `meta` fields I'm simply keeping the same format as other `lrexlib` variants for consistency and potential back-portability for fixing `mudlet` (I'm also using a version equal to other variants' version, which is older than the upstream latest).
