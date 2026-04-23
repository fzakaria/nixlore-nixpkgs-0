From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixl: init at 1.0.1
Date: Thu, 23 Apr 2026 23:54:12 +0000
Message-ID: <512187.rc3134628124@nixpkgs.nixlore.dev>
In-Reply-To: <512187.patch.62e106f88779@nixpkgs.nixlore.dev>
References: <512187@nixpkgs.nixlore.dev> <512187.patch.62e106f88779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512187#discussion_r3134628124
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixl/package.nix b/pkgs/by-name/ni/nixl/package.nix
> @@ -0,0 +1,156 @@
> [...]
> +  meta = {
> +    description = "NVIDIA Inference Xfer Library";
> +    homepage = "https://github.com/ai-dynamo/nixl";
> +    changelog = "https://github.com/ai-dynamo/nixl/releases/tag/${finalAttrs.src.tag}";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ GaetanLepage ];
> +    platforms = lib.platforms.all;
> +    broken = !cudaSupport;

So why not use `cudaStdenv` unconditionally?
