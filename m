From: "hoh" <hoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.unsloth: add CUDA tests using GPU
Date: Thu, 11 Sep 2025 06:20:53 +0000
Message-ID: <441728.rc2338802009@nixpkgs.nixlore.dev>
In-Reply-To: <441728.rc2338118745@nixpkgs.nixlore.dev>
References: <441728@nixpkgs.nixlore.dev> <441728.rc2338118745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441728#discussion_r2338802009
X-GitHub-Login: hoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/unsloth/default.nix b/pkgs/development/python-modules/unsloth/default.nix
> @@ -112,19 +127,22 @@ buildPythonPackage rec {
>        cudaPackages312 = cudaPackages.overrideScope (final: prev: {
>          python3Packages = python.pkgs;

Can you explain what you mean with a code example?
