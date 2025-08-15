From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python313Packages.scanpy: init at 1.11.4
Date: Fri, 15 Aug 2025 04:36:06 +0000
Message-ID: <433795.rc2278209999@nixpkgs.nixlore.dev>
In-Reply-To: <433795.patch.3bd110ed33eb@nixpkgs.nixlore.dev>
References: <433795@nixpkgs.nixlore.dev> <433795.patch.3bd110ed33eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433795#discussion_r2278209999
X-GitHub-Login: samuela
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

what are the logs like? can we create issues upstream to link to here?
