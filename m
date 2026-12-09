From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/comfyui: add declarative custom node support; comfyui-custom-nodes.comfyui-crystools: init at 1.26.0
Date: Wed, 09 Dec 2026 18:42:11 +0000
Message-ID: <550095.rc4861758430@nixpkgs.nixlore.dev>
In-Reply-To: <550095.patch.053297ca6f8f@nixpkgs.nixlore.dev>
References: <550095@nixpkgs.nixlore.dev> <550095.patch.053297ca6f8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550095#discussion_r4861758430
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209184211.AYsWX0_alYdRu6GvKR1VlhpVS5S3n_-zHZD0hP0R4Dw@z>

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2123,6 +2123,13 @@ with pkgs;
>  
>    buildComfyUICustomNode = callPackage ../by-name/co/comfyui/build-custom-node.nix { };
>  
> +  comfyui-custom-nodes = recurseIntoAttrs (

That should be part of the last commit rather.
