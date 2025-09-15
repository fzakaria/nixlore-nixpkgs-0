From: "hoh" <hoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.unsloth: add CUDA tests using GPU
Date: Mon, 15 Sep 2025 15:28:54 +0000
Message-ID: <441728.rc2349381975@nixpkgs.nixlore.dev>
In-Reply-To: <441728.rc2338118745@nixpkgs.nixlore.dev>
References: <441728@nixpkgs.nixlore.dev> <441728.rc2338118745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441728#discussion_r2349381975
X-GitHub-Login: hoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/unsloth/default.nix b/pkgs/development/python-modules/unsloth/default.nix
> @@ -112,19 +127,22 @@ buildPythonPackage rec {
>        cudaPackages312 = cudaPackages.overrideScope (final: prev: {
>          python3Packages = python.pkgs;

Note that I am targeting Python 3.12 since [Tensorflow 2.19 does not support Python 3.13](https://github.com/tensorflow/tensorflow/issues/78774) and the newer [Tensorflow 2.20 is not yet merged in Nixpkgs](https://github.com/NixOS/nixpkgs/pull/436579)
