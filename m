From: "Keksgesicht" <Keksgesicht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/installer: add new options to customize sd-card image creation
Date: Tue, 21 Oct 2025 23:17:45 +0000
Message-ID: <450774.rc2449948167@nixpkgs.nixlore.dev>
In-Reply-To: <450774.rc2449926605@nixpkgs.nixlore.dev>
References: <450774@nixpkgs.nixlore.dev> <450774.rc2449926605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450774#discussion_r2449948167
X-GitHub-Login: Keksgesicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/sd-card/sd-image.nix b/nixos/modules/installer/sd-card/sd-image.nix
> @@ -254,11 +277,11 @@ in
>              echo "file sd-image $img" >> $out/nix-support/hydra-build-products
>            fi
>  
> -          root_fs=${rootfsImage}
> +          root_fs=${config.sdImage.rootImage}

Sorry it is late and two other projects keep me busy. I thought I tested for that, but I just quickly launched a `nixos-rebuild` which builds `config.system.build.toplevel` but these changes only effect `config.system.build.sdImage`.
