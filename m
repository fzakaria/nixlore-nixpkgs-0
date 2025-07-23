From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.gstools: 1.6.1 -> 1.7.0
Date: Wed, 23 Jul 2025 15:56:41 +0000
Message-ID: <426988.rc2226037289@nixpkgs.nixlore.dev>
In-Reply-To: <426988.rc2223938833@nixpkgs.nixlore.dev>
References: <426988@nixpkgs.nixlore.dev> <426988.rc2223938833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426988#discussion_r2226037289
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gstools/default.nix b/pkgs/development/python-modules/gstools/default.nix
> @@ -5,58 +5,71 @@
> [...]
>    pyproject = true;
>  
>    src = fetchFromGitHub {
>      owner = "GeoStat-Framework";
>      repo = "GSTools";
>      tag = "v${version}";
> -    hash = "sha256-Aieuk0Xjlut8rTZoFHcBpPtyIj/fstMrHiiKyDOpQlg=";
> +    hash = "sha256-5Aaa5Um9yTIAFURW7xd9x1ukhheD7zr1Gj5MQWd/idU=";

@sikmir thank you. I had an outdated hash. Not sure why it still built, perhaps it was building the old version.
