From: "DuskyElf" <DuskyElf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] voxtype,voxtype-{vulkan,onnx}: init at 0.6.3
Date: Tue, 17 Feb 2026 16:09:33 +0000
Message-ID: <491124.rc2817849612@nixpkgs.nixlore.dev>
In-Reply-To: <491124.rc2815868880@nixpkgs.nixlore.dev>
References: <491124@nixpkgs.nixlore.dev> <491124.rc2815868880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491124#discussion_r2817849612
X-GitHub-Login: DuskyElf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/voxtype/package.nix b/pkgs/by-name/vo/voxtype/package.nix
> @@ -0,0 +1,101 @@
> [...]
> +  pciutils,
> +
> +  shaderc,
> +  vulkan-headers,
> +  vulkan-loader,
> +
> +  # one of `[ null false "vulkan" ]`
> +  acceleration ? null,

I saw that `acceleration` pattern in ollama here -
https://github.com/NixOS/nixpkgs/blob/36e6063a3b70c945c5a364d80e10a239adbea804/pkgs/by-name/ol/ollama/package.nix#L38-L39
