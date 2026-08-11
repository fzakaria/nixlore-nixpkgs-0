From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cuda-cccl: init at 1.2.0
Date: Tue, 11 Aug 2026 16:35:58 +0000
Message-ID: <550937.rc3759859289@nixpkgs.nixlore.dev>
In-Reply-To: <550937.patch.5088bc9cc3fc@nixpkgs.nixlore.dev>
References: <550937@nixpkgs.nixlore.dev> <550937.patch.5088bc9cc3fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550937#discussion_r3759859289
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cuda-cccl/default.nix b/pkgs/development/python-modules/cuda-cccl/default.nix
> @@ -0,0 +1,119 @@
> [...]
> +
> +  # passthru
> +  nix-update-script,
> +}:
> +
> +buildPythonPackage.override { stdenv = cudaPackages.backendStdenv; } (finalAttrs: {
> +  pname = "cuda-cccl";
> +  version = "1.1.1";

The version is `1.1.1` but the PR mentions `3.4.2`.
