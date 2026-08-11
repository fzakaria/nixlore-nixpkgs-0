From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pumpkin: init at 0-unstable-2026-07-25; nixos/pumpkin: init module
Date: Tue, 11 Aug 2026 11:26:04 +0000
Message-ID: <545183.rc3757504986@nixpkgs.nixlore.dev>
In-Reply-To: <545183.r4905529319@nixpkgs.nixlore.dev>
References: <545183@nixpkgs.nixlore.dev> <545183.r4905529319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545183#discussion_r3757504986
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pu/pumpkin-mc/package.nix b/pkgs/by-name/pu/pumpkin-mc/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  };
> +
> +  meta = {
> +    description = "Minecraft server built entirely in Rust, focused on performance, compatibility and configurability";
> +    homepage = "https://pumpkinmc.org/";
> +    changelog = "https://github.com/Pumpkin-MC/Pumpkin/commits/master/";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = with lib.maintainers; [ DerGrumpf ];

I'd be happy to maintain this with you if you'd like, nixpkgs maintainer id `jk`
