From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixl: init at 1.0.1
Date: Fri, 24 Apr 2026 08:34:55 +0000
Message-ID: <512187.rc3136459427@nixpkgs.nixlore.dev>
In-Reply-To: <512187.rc3134628124@nixpkgs.nixlore.dev>
References: <512187@nixpkgs.nixlore.dev> <512187.rc3134628124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512187#discussion_r3136459427
X-GitHub-Login: GaetanLepage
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

Technically, there's indeed no difference. I think it is slightly more conventional to keep the implem "as is the package could work with non-cuda".
I think both are fine. If you really want me to change I can.
