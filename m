From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] luaPackages.{md5,utf8,lsqlite3}: init
Date: Thu, 19 Mar 2026 23:45:54 +0000
Message-ID: <501450.rc2963315152@nixpkgs.nixlore.dev>
In-Reply-To: <501450.rc2963302672@nixpkgs.nixlore.dev>
References: <501450@nixpkgs.nixlore.dev> <501450.rc2963302672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501450#discussion_r2963315152
X-GitHub-Login: UlyssesZh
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

I'm afraid not. It uses MD5 to communicate with the online server.
