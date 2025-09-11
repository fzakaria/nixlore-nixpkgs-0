From: "hoh" <hoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.unsloth: add CUDA tests using GPU
Date: Thu, 11 Sep 2025 07:48:56 +0000
Message-ID: <441728.rc2339212434@nixpkgs.nixlore.dev>
In-Reply-To: <441728.rc2336270469@nixpkgs.nixlore.dev>
References: <441728@nixpkgs.nixlore.dev> <441728.rc2336270469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441728#discussion_r2339212434
X-GitHub-Login: hoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/triton/default.nix b/pkgs/development/python-modules/triton/default.nix
> @@ -120,6 +120,18 @@ buildPythonPackage rec {
>      zlib
>    ];
>  
> +#  propagatedBuildInputs = [ stdenv.cc.cc ];

I opened the PR as draft with some attempts to get things to work, it was not ready yet.
