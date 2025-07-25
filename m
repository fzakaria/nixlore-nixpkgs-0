From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pygments: 2.19.1 -> 2.19.2
Date: Fri, 25 Jul 2025 12:45:37 +0000
Message-ID: <428030.rc2230998791@nixpkgs.nixlore.dev>
In-Reply-To: <428030.patch.2f9f0ac7054e@nixpkgs.nixlore.dev>
References: <428030@nixpkgs.nixlore.dev> <428030.patch.2f9f0ac7054e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428030#discussion_r2230998791
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygments/default.nix b/pkgs/development/python-modules/pygments/default.nix
> @@ -1,7 +1,7 @@
>  {
>    lib,
>    buildPythonPackage,
> -  fetchPypi,
> +  fetchFromGitHub,

Ooh, I wouldn't switch to github just because you can. Because python devs build off of pypi themselves, sometimes you can get problems with compat with other packages in the ecosystem. Hence I'd recommend against it. I [caused a big breakage](https://github.com/NixOS/nixpkgs/issues/425335) when I did that...
