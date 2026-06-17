From: "fstracke" <fstracke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hamlib: update hamlib to version 4.7.1
Date: Wed, 17 Jun 2026 15:08:59 +0000
Message-ID: <528494.rc3429255371@nixpkgs.nixlore.dev>
In-Reply-To: <528494.rc3424052368@nixpkgs.nixlore.dev>
References: <528494@nixpkgs.nixlore.dev> <528494.rc3424052368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528494#discussion_r3429255371
X-GitHub-Login: fstracke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hamlib_4/package.nix b/pkgs/by-name/ha/hamlib_4/package.nix
> @@ -23,11 +23,11 @@ let
> [...]
>    pname = "hamlib";
> -  version = "4.6.2";
> +  version = "4.7.1";
>  
>    src = fetchurl {
> -    url = "mirror://sourceforge/hamlib/hamlib-${finalAttrs.version}.tar.gz";
> -    hash = "sha256-sqxz9E3RFh6V/e5slSdhRHV2R7+S1/2zae4v5B7Ueug=";
> +    url = "https://github.com/Hamlib/Hamlib/releases/download/${finalAttrs.version}/hamlib-${finalAttrs.version}.tar.gz";

Have not had any success using that method (probs because I am not too familiar with that method). I can tinker with that for the upcoming releases, but I thought since this works it'd be best to update the package first.
