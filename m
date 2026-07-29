From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages: various fixes
Date: Wed, 29 Jul 2026 23:47:35 +0000
Message-ID: <545322.rc3678811196@nixpkgs.nixlore.dev>
In-Reply-To: <545322.patch.e5a89c72bae6@nixpkgs.nixlore.dev>
References: <545322@nixpkgs.nixlore.dev> <545322.patch.e5a89c72bae6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545322#discussion_r3678811196
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/anndata/default.nix b/pkgs/development/python-modules/anndata/default.nix
> @@ -128,17 +143,22 @@ buildPythonPackage rec {
>    ]
>    ++ lib.optionals (stdenv.hostPlatform.isAarch64 && stdenv.hostPlatform.isDarwin) [
>      # RuntimeError: Cluster failed to start: [Errno 1] Operation not permitted
> -    "test_dask_distributed_write"
> -    "test_read_lazy_h5_cluster"
> +    # "test_dask_distributed_write"

remove ?
