From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.lrexlib-pcre: drop
Date: Mon, 03 Aug 2026 21:00:41 +0000
Message-ID: <548558.rc3707644723@nixpkgs.nixlore.dev>
In-Reply-To: <548558.patch.4b1dc6b9ba76@nixpkgs.nixlore.dev>
References: <548558@nixpkgs.nixlore.dev> <548558.patch.4b1dc6b9ba76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548558#discussion_r3707644723
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
> @@ -1344,3 +1335,6 @@ in
>  
>    # keep-sorted end
>  }
> +// lib.optionalAttrs config.allowAliases {
> +  lrexlib-pcre = throw "lrexlib-pcre was removed as the PCRE library is end-of-live"; # added 2026-08-03

nit: typo
 
```suggestion
  lrexlib-pcre = throw "lrexlib-pcre was removed as the PCRE library is end-of-life"; # added 2026-08-03
```
