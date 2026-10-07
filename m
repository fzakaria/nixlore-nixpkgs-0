From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steel-language-server: use openssl over vendored version
Date: Wed, 07 Oct 2026 03:23:38 +0000
Message-ID: <571148.rc4202746301@nixpkgs.nixlore.dev>
In-Reply-To: <571148.rc4202699867@nixpkgs.nixlore.dev>
References: <571148@nixpkgs.nixlore.dev> <571148.rc4202699867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571148#discussion_r4202746301
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/steel-language-server/package.nix b/pkgs/by-name/st/steel-language-server/package.nix
> @@ -14,11 +15,15 @@ rustPlatform.buildRustPackage {
>      postPatch
>      ;
>  
> +  env.OPENSSL_NO_VENDOR = 1;

its the same thing.... no thanks.
```
rg "OPENSSL_NO_VENDOR = true" | wc -l 
      92
rg "OPENSSL_NO_VENDOR = 1" | wc -l 
      83
```
both are equally valid ;)
