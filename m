From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python3Packages.torch-audiomentations: cleanup, skip failing tests
Date: Mon, 03 Nov 2025 16:32:19 +0000
Message-ID: <457825.rc2487124651@nixpkgs.nixlore.dev>
In-Reply-To: <457825.patch.ee449a8453b8@nixpkgs.nixlore.dev>
References: <457825@nixpkgs.nixlore.dev> <457825.patch.ee449a8453b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457825#discussion_r2487124651
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch-audiomentations/default.nix b/pkgs/development/python-modules/torch-audiomentations/default.nix
> @@ -2,24 +2,27 @@
> [...]
> +  pytest-cov-stub,
> +  pytestCheckHook,
>  }:
>  
>  buildPythonPackage rec {
>    pname = "torch-audiomentations";
>    version = "0.12.0";
>    pyproject = true;

I'm curious, what's the reason for removing `disabled`?
