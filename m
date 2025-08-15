From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python313Packages.scanpy: init at 1.11.4
Date: Fri, 15 Aug 2025 15:30:47 +0000
Message-ID: <433795.rc2279273515@nixpkgs.nixlore.dev>
In-Reply-To: <433795.rc2278209999@nixpkgs.nixlore.dev>
References: <433795@nixpkgs.nixlore.dev> <433795.rc2278209999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433795#discussion_r2279273515
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scanpy/default.nix b/pkgs/development/python-modules/scanpy/default.nix
> @@ -0,0 +1,182 @@
> [...]
> +    "scanpy.plotting._tools.scatterplots.spatial"
> +    "test_clip"
> +    "test_download_failure"
> +    "test_mean_var"
> +    "test_regress_out_int"
> +    "test_score_with_reference"
> +
> +    # failure, unclear reason:

So one of them was another data download issue and the other is some violated assumption about the filesystem. I didn't bother to solve it but updated the comment at least.
