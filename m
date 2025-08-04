From: "jmmaloney4" <jmmaloney4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.gcsfs: 2025.3.2 -> 2025.7.0
Date: Mon, 04 Aug 2025 17:10:15 +0000
Message-ID: <426554.rc2252110767@nixpkgs.nixlore.dev>
In-Reply-To: <426554.rc2251709163@nixpkgs.nixlore.dev>
References: <426554@nixpkgs.nixlore.dev> <426554.rc2251709163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426554#discussion_r2252110767
X-GitHub-Login: jmmaloney4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/adlfs/default.nix b/pkgs/development/python-modules/adlfs/default.nix
> @@ -15,7 +15,7 @@
>  
>  buildPythonPackage rec {
>    pname = "adlfs";
> -  version = "2024.12.0";
> +  version = "2024.7.0";

Ah no 2024.12.0 is just a tag in the repo, not a github release so I missed it. Reverted back to the existing version 2024.12.0 which is the latest.
