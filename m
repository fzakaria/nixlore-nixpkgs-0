From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cuda-cccl: init at 1.2.0
Date: Sun, 20 Sep 2026 12:24:00 +0000
Message-ID: <550937.rc4056928067@nixpkgs.nixlore.dev>
In-Reply-To: <550937.rc3952171311@nixpkgs.nixlore.dev>
References: <550937@nixpkgs.nixlore.dev> <550937.rc3952171311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550937#discussion_r4056928067
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cuda-cccl/default.nix b/pkgs/development/python-modules/cuda-cccl/default.nix
> @@ -0,0 +1,170 @@
> [...]
> +  ];
> +
> +  # Tests require access to a GPU
> +  doCheck = false;
> +  passthru = {
> +    gpuCheck = finalAttrs.finalPackage.overrideAttrs {
> +      requiredSystemFeatures = [ "cuda" ];
> +      doInstallCheck = true;

Ah right. I forget. So weird lol. Thanks
