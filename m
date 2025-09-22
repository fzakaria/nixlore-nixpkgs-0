From: "hoh" <hoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.unsloth: add CUDA tests using GPU
Date: Mon, 22 Sep 2025 14:48:24 +0000
Message-ID: <441728.rc2368810226@nixpkgs.nixlore.dev>
In-Reply-To: <441728.rc2368572834@nixpkgs.nixlore.dev>
References: <441728@nixpkgs.nixlore.dev> <441728.rc2368572834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441728#discussion_r2368810226
X-GitHub-Login: hoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/unsloth/default.nix b/pkgs/development/python-modules/unsloth/default.nix
> @@ -27,8 +27,30 @@
> [...]
> +  python,
> +  fetchFromGitHub,
> +  stdenv,
>  }:
>  
> +let
> +  # Test files are absent from the PyPI package, so we fetch them separately.
> +  testSrc = fetchFromGitHub {

See https://github.com/NixOS/nixpkgs/pull/441728#pullrequestreview-3223997070
