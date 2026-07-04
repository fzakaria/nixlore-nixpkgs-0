From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hamlib: update hamlib to version 4.7.1
Date: Sat, 04 Jul 2026 22:27:48 +0000
Message-ID: <528494.rc3523939610@nixpkgs.nixlore.dev>
In-Reply-To: <528494.patch.07feee855f1d@nixpkgs.nixlore.dev>
References: <528494@nixpkgs.nixlore.dev> <528494.patch.07feee855f1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528494#discussion_r3523939610
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hamlib_4/package.nix b/pkgs/by-name/ha/hamlib_4/package.nix
> @@ -23,11 +25,13 @@ let
> [...]
>  
> -  src = fetchurl {
> -    url = "mirror://sourceforge/hamlib/hamlib-${finalAttrs.version}.tar.gz";
> -    hash = "sha256-sqxz9E3RFh6V/e5slSdhRHV2R7+S1/2zae4v5B7Ueug=";
> +  src = fetchFromGitHub {
> +    owner = "Hamlib";
> +    repo = "Hamlib";
> +    tag = "${finalAttrs.version}";

```suggestion
    tag = finalAttrs.version;
```
