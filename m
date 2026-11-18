From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add ngi team to pycalendar packages
Date: Wed, 18 Nov 2026 18:36:12 +0000
Message-ID: <589544.rc4618980826@nixpkgs.nixlore.dev>
In-Reply-To: <589544.rc4618589010@nixpkgs.nixlore.dev>
References: <589544@nixpkgs.nixlore.dev> <589544.rc4618589010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589544#discussion_r4618980826
X-GitHub-Login: eljamm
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

I respected your wishes as the maintainer of the packages in this PR and I reverted the changes there even though I don't agree that we should use `src.tag`. But for the ones maintained by @erictapen, I'm going to keep this unless she also wants them reverted.
