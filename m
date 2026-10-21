From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flashinfer-jit-cache: init at 0.7.2
Date: Wed, 21 Oct 2026 15:16:19 +0000
Message-ID: <574632.rc4338553967@nixpkgs.nixlore.dev>
In-Reply-To: <574632.patch.8e89b89ad1d0@nixpkgs.nixlore.dev>
References: <574632@nixpkgs.nixlore.dev> <574632.patch.8e89b89ad1d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574632#discussion_r4338553967
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flashinfer-jit-cache/default.nix b/pkgs/development/python-modules/flashinfer-jit-cache/default.nix
> @@ -0,0 +1,123 @@
> [...]
> +    tqdm
> +  ];
> +
> +  nativeBuildInputs = [
> +    build
> +    ninja
> +    (lib.getBin cudaPackages.cuda_nvcc)
> +    writableTmpDirAsHomeHook

Typically this is in nativeCheckInputs, right?
