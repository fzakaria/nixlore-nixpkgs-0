From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add ngi team to pycalendar packages
Date: Wed, 18 Nov 2026 23:50:37 +0000
Message-ID: <589544.rc4622470656@nixpkgs.nixlore.dev>
In-Reply-To: <589544.rc4618589010@nixpkgs.nixlore.dev>
References: <589544@nixpkgs.nixlore.dev> <589544.rc4618589010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589544#discussion_r4622470656
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mergecal/default.nix b/pkgs/development/python-modules/mergecal/default.nix
> @@ -41,8 +41,10 @@ buildPythonPackage rec {
>  
>    meta = {
>      homepage = "https://mergecal.readthedocs.io/en/latest/";
> -    changelog = "https://github.com/mergecal/python-mergecal/blob/${src.tag}/CHANGELOG.md";
> +    changelog = "https://github.com/mergecal/python-mergecal/blob/${finalAttrs.src.rev}/CHANGELOG.md";

I thought she does: https://github.com/NixOS/nixpkgs/pull/589544#discussion_r4613130924
