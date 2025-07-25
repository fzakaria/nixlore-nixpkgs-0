From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pygments: 2.19.1 -> 2.19.2
Date: Fri, 25 Jul 2025 13:02:00 +0000
Message-ID: <428030.rc2231031656@nixpkgs.nixlore.dev>
In-Reply-To: <428030.rc2230998791@nixpkgs.nixlore.dev>
References: <428030@nixpkgs.nixlore.dev> <428030.rc2230998791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428030#discussion_r2231031656
X-GitHub-Login: ryand56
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

Ah okay, I'll revert it. I read about this somewhere but if this causes breakages then I don't want to take any chances.
