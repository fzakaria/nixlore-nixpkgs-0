From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/immich: add machine-learning acceleration options
Date: Sun, 31 May 2026 17:08:56 +0000
Message-ID: <516980.rc3330612360@nixpkgs.nixlore.dev>
In-Reply-To: <516980.rc3330378052@nixpkgs.nixlore.dev>
References: <516980@nixpkgs.nixlore.dev> <516980.rc3330378052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516980#discussion_r3330612360
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
> @@ -198,6 +214,26 @@ in
>          // {
>            default = true;
>          };
> +      acceleration = mkOption {
> +        type = types.nullOr (types.enum [ "rocm" ]);

Yes, I expanded `machine-learning.acceleration` to include `cuda` and wired both CUDA and ROCm through the same `DEVICE` and `onnxruntime` override path.
