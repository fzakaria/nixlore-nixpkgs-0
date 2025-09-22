From: "hoh" <hoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.unsloth: add CUDA tests using GPU
Date: Mon, 22 Sep 2025 14:47:25 +0000
Message-ID: <441728.rc2368805108@nixpkgs.nixlore.dev>
In-Reply-To: <441728.rc2368572834@nixpkgs.nixlore.dev>
References: <441728@nixpkgs.nixlore.dev> <441728.rc2368572834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441728#discussion_r2368805108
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

Minor releases are published on PyPI but don't appear on GitHub (unless scraping the source code, with no consistent commit message or content).

https://github.com/user-attachments/assets/7a503855-e2d0-491d-8b41-5fa215183562
