From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocmPackages.{rocshmem,hipsparselt}: init at 7.2.3
Date: Sun, 05 Jul 2026 04:23:40 +0000
Message-ID: <538426.rc3524308805@nixpkgs.nixlore.dev>
In-Reply-To: <538426.rc3523542336@nixpkgs.nixlore.dev>
References: <538426@nixpkgs.nixlore.dev> <538426.rc3523542336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538426#discussion_r3524308805
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/rocshmem/default.nix b/pkgs/development/rocm-modules/rocshmem/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +    "-DGPU_TARGETS=${lib.concatStringsSep ";" gpuTargets}"
> +  ];
> +
> +  passthru.updateScript = rocmUpdateScript { inherit finalAttrs; };
> +
> +  meta = {
> +    description = "The ROCm OpenSHMEM (rocSHMEM) runtime";
> +    homepage = "https://github.com/ROCm/rocSHMEM";

We can fix it when they actually publish it in the combination repo.
