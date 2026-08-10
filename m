From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ipu7: init
Date: Mon, 10 Aug 2026 22:13:24 +0000
Message-ID: <542085.rc3753799718@nixpkgs.nixlore.dev>
In-Reply-To: <542085.patch.5834faad7a54@nixpkgs.nixlore.dev>
References: <542085@nixpkgs.nixlore.dev> <542085.patch.5834faad7a54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542085#discussion_r3753799718
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/ipu7-drivers/default.nix b/pkgs/os-specific/linux/ipu7-drivers/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +      hash = "sha256-9wz+t4w94ymx4Ro634mIgRNAhaPj1Di514h2KRBljMU=";
> +    })
> +    (fetchpatch {
> +      name = "guard-ipu7_dir-for-in-tree-core-builds.patch";
> +      # https://github.com/intel/ipu7-drivers/pull/88
> +      url = "https://github.com/intel/ipu7-drivers/commit/61ace27b1409a15a7e22f959277c256690f10a31.patch";
> +      hash = "sha256-7UYUUqRXOLAmGNX/ymfnFjow0Xajxf3GC+ne98nBdDo=";
> +    })

Those are not merged, please vendor the patches
