From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_python3Packages.tinygrad:_disable_broken_test?= =?utf-8?q?=5Ffloat=5Fto=5Ffp8e4m3=5Fextrem=E2=80=A6?=
Date: Mon, 05 Oct 2026 19:28:58 +0000
Message-ID: <570250.rc4187912555@nixpkgs.nixlore.dev>
In-Reply-To: <570250.rc4179124959@nixpkgs.nixlore.dev>
References: <570250@nixpkgs.nixlore.dev> <570250.rc4179124959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570250#discussion_r4187912555
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tinygrad/default.nix b/pkgs/development/python-modules/tinygrad/default.nix
> @@ -250,6 +252,7 @@ buildPythonPackage (finalAttrs: {
>      # Skipped when building on Hydra (no network access),
>      # but interferes with local builds
>      "test_xlm_roberta_large"
> +

Done
