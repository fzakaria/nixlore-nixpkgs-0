From: "stefanboca" <stefanboca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cudaPackages.cuda_tileiras: init
Date: Thu, 08 Oct 2026 23:19:23 +0000
Message-ID: <571916.rc4225113195@nixpkgs.nixlore.dev>
In-Reply-To: <571916.patch.0df7774af1be@nixpkgs.nixlore.dev>
References: <571916@nixpkgs.nixlore.dev> <571916.patch.0df7774af1be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571916#discussion_r4225113195
X-GitHub-Login: stefanboca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/packages/cuda_tileiras.nix b/pkgs/development/cuda-modules/packages/cuda_tileiras.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  outputs = [
> +    "out"
> +  ];
> +
> +  meta = {
> +    description = "CUDA TileIR Assembler";
> +    longDescription = ''

I grabbed (copy/pasted) this description from https://developer.nvidia.com/cuda/tile and https://docs.nvidia.com/cuda/tile-ir/latest/. As far as I can tell there's no page or description dedicated to `tileiras` itself. I'm not sure whether there's a better `longDescription`?
