From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] luaPackages.{md5,utf8,lsqlite3}: init
Date: Thu, 19 Mar 2026 23:41:40 +0000
Message-ID: <501450.rc2963302672@nixpkgs.nixlore.dev>
In-Reply-To: <501450.patch.436c49734705@nixpkgs.nixlore.dev>
References: <501450@nixpkgs.nixlore.dev> <501450.patch.436c49734705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501450#discussion_r2963302672
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
> @@ -3710,6 +3741,35 @@ final: prev: {
> [...]
> +        url = "https://github.com/keplerproject/md5/archive/1.3.tar.gz";
> +        sha256 = "193dsjgnzrnykpmx68njkv72fxh2gb3llqgx2lgbgnf5i66shiq7";
> +      };
> +
> +      disabled = luaOlder "5.0";
> +
> +      meta = {
> +        homepage = "http://keplerproject.github.io/md5/";

can rizu work/be patched to work without md5 ? md5 is a weak algorithm and this release is 6 years old with the website gone etc ?
