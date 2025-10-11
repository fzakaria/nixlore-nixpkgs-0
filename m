From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tenstorrent: meta.maintainers & utilities
Date: Sat, 11 Oct 2025 04:43:37 +0000
Message-ID: <450888.rc2422482643@nixpkgs.nixlore.dev>
In-Reply-To: <450888.patch.954d1e2a010e@nixpkgs.nixlore.dev>
References: <450888@nixpkgs.nixlore.dev> <450888.patch.954d1e2a010e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450888#discussion_r2422482643
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/tenstorrent.nix b/nixos/modules/hardware/tenstorrent.nix
> @@ -23,7 +23,11 @@ in
>        tt-kmd
>      ];
>  
> -    # TODO: add tt-smi to environment.systemPackages once https://github.com/NixOS/nixpkgs/pull/444714 is merged
> -    # TODO: add tt-system-tools to environment.systemPackages once https://github.com/NixOS/nixpkgs/pull/444748 is merged
> +    environment.systemPackages = with pkgs; [
> +      tt-smi

python3Packages.tt-smi?
