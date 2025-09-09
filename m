From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] verible: fix darwin hash
Date: Tue, 09 Sep 2025 12:14:15 +0000
Message-ID: <441058.rc2333320028@nixpkgs.nixlore.dev>
In-Reply-To: <441058.rc2329012720@nixpkgs.nixlore.dev>
References: <441058@nixpkgs.nixlore.dev> <441058.rc2329012720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441058#discussion_r2333320028
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/verible/package.nix b/pkgs/by-name/ve/verible/package.nix
> @@ -53,7 +53,7 @@ buildBazelPackage rec {
>        {
>          aarch64-linux = "sha256-jgh+wEqZba30MODmgmPoQn1ErNmm40d16jB/kE2jYPg=";
>          x86_64-linux = "sha256-kiI/LX0l9ERxItsqiAyl+BP3QnLr0Ly2YVb988M4jVs=";
> -        aarch64-darwin = "sha256-bkw4ErWYblzr3lQhoXSBqIBHjXzhZHeTKdT0E/YsiFQ=";
> +        aarch64-darwin = "sha256-Ivx6KCzAxy6DAffVirb90ZMSGTIS/UXQEhZQebFjV3s=";

Ok, good to know. How exactly should this be done? Is there any related section in the manual?
