From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openrc: init at 0.64.0; nixos/modular-services: make backend switchable; nixos/modular-services: add OpenRC consumer; nixos/tests: added openrc
Date: Sat, 05 Dec 2026 21:08:27 +0000
Message-ID: <597017.rc4813332786@nixpkgs.nixlore.dev>
In-Reply-To: <597017.rc4803400771@nixpkgs.nixlore.dev>
References: <597017@nixpkgs.nixlore.dev> <597017.rc4803400771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597017#discussion_r4813332786
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/service/backend.nix b/nixos/modules/system/service/backend.nix
> @@ -0,0 +1,18 @@
> [...]
> +    example = "openrc";
> +    description = ''
> +      Which service manager backend handles NixOS modular services (`system.services`).
> +
> +      - `systemd`: generate systemd units.
> +      - `openrc`: generate OpenRC init scripts.
> +    '';
> +  };

Because I've dropped the `backend.nix` in favour for an more decentralized approach, like @KiaraGrouwstra suggested it, we could technically call this resolved.
