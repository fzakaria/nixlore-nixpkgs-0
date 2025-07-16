From: "taciturnaxolotl" <taciturnaxolotl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rapidraw: init at 1.2.12
Date: Wed, 16 Jul 2025 16:27:52 +0000
Message-ID: <425819.rc2210913987@nixpkgs.nixlore.dev>
In-Reply-To: <425819.rc2210895028@nixpkgs.nixlore.dev>
References: <425819@nixpkgs.nixlore.dev> <425819.rc2210895028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425819#discussion_r2210913987
X-GitHub-Login: taciturnaxolotl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rapidraw/package.nix b/pkgs/by-name/ra/rapidraw/package.nix
> @@ -0,0 +1,148 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "rapidraw";
> +  version = "1.2.6";
> +
> +  src = fetchFromGitHub {
> +    owner = "CyberTimon";
> +    repo = "RapidRAW";
> +    rev = "70de8ed1bb77f0d7243c1a79be7c83143d59d085";

oh sweet! i had originally done it that way but when reading the checklist thought it advised against that
