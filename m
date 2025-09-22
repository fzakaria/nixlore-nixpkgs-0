From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.scanpy: skip failing test
Date: Mon, 22 Sep 2025 14:39:14 +0000
Message-ID: <444787.rc2368761195@nixpkgs.nixlore.dev>
In-Reply-To: <444787.rc2366189413@nixpkgs.nixlore.dev>
References: <444787@nixpkgs.nixlore.dev> <444787.rc2366189413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444787#discussion_r2368761195
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scanpy/default.nix b/pkgs/development/python-modules/scanpy/default.nix
> @@ -165,6 +165,9 @@ buildPythonPackage rec {
>  
>      # fails to find the trivial test script for some reason:
>      "test_external"
> +
> +    # AssertionError: Not equal to tolerance rtol=1e-07, atol=0
> +    "test_connectivities_euclidean"

I subscribed on the repo's release notifications.
I think I'll remember when updating it next time :)
