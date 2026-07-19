From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.anndata: 0.12.7 -> 0.13.2
Date: Sun, 19 Jul 2026 06:14:12 +0000
Message-ID: <543253.rc3610015620@nixpkgs.nixlore.dev>
In-Reply-To: <543253.patch.6d821bb344df@nixpkgs.nixlore.dev>
References: <543253@nixpkgs.nixlore.dev> <543253.patch.6d821bb344df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543253#discussion_r3610015620
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/anndata/default.nix b/pkgs/development/python-modules/anndata/default.nix
> @@ -128,17 +146,22 @@ buildPythonPackage rec {
>    ]
>    ++ lib.optionals (stdenv.hostPlatform.isAarch64 && stdenv.hostPlatform.isDarwin) [
>      # RuntimeError: Cluster failed to start: [Errno 1] Operation not permitted
> -    "test_dask_distributed_write"
> -    "test_read_lazy_h5_cluster"
> +    # "test_dask_distributed_write"
> +    # "test_read_lazy_h5_cluster"
>    ];

let's just remove these
