From: "DuskyElf" <DuskyElf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] voxtype,voxtype-{vulkan,onnx}: init at 0.6.3
Date: Mon, 16 Feb 2026 19:47:30 +0000
Message-ID: <491124.rc2813839742@nixpkgs.nixlore.dev>
In-Reply-To: <491124.rc2813823143@nixpkgs.nixlore.dev>
References: <491124@nixpkgs.nixlore.dev> <491124.rc2813823143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491124#discussion_r2813839742
X-GitHub-Login: DuskyElf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3606,6 +3606,9 @@ with pkgs;
>      vkbasalt32 = pkgsi686Linux.vkbasalt;
>    };
>  
> +  voxtype-cpu = callPackage ../by-name/vo/voxtype/package.nix { acceleration = null; };

Ah, makes sense. fixed it, thanks : )
