From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pysim: unstable-2023-08-13 -> 1.0
Date: Mon, 01 Sep 2025 09:35:12 +0000
Message-ID: <439049.rc2313425934@nixpkgs.nixlore.dev>
In-Reply-To: <439049.patch.8081cd53c47c@nixpkgs.nixlore.dev>
References: <439049@nixpkgs.nixlore.dev> <439049.patch.8081cd53c47c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439049#discussion_r2313425934
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysim/default.nix b/pkgs/development/python-modules/pysim/default.nix
> @@ -22,7 +22,7 @@
>  
>  buildPythonPackage {
>    pname = "pysim";
> -  version = "unstable-2023-08-13";
> +  version = "1.0";

This is wrong, 289fd28091e046868c64d29658db45f88e24900f got tagged as v1.0, not 09ff0e2b433b7143d5b40b4494744569b805e554.
