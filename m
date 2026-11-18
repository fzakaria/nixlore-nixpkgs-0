From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add ngi team to pycalendar packages
Date: Wed, 18 Nov 2026 18:03:22 +0000
Message-ID: <589544.rc4618589010@nixpkgs.nixlore.dev>
In-Reply-To: <589544.patch.58267be062f9@nixpkgs.nixlore.dev>
References: <589544@nixpkgs.nixlore.dev> <589544.patch.58267be062f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589544#discussion_r4618589010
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

```suggestion
    changelog = "https://github.com/mergecal/python-mergecal/blob/${finalAttrs.src.tag}/CHANGELOG.md";
```
