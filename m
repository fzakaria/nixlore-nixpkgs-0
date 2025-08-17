From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-init: init at 0.1.0
Date: Sun, 17 Aug 2025 09:37:46 +0000
Message-ID: <433154.rc2280804771@nixpkgs.nixlore.dev>
In-Reply-To: <433154.patch.d0c03e4c5abf@nixpkgs.nixlore.dev>
References: <433154@nixpkgs.nixlore.dev> <433154.patch.d0c03e4c5abf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433154#discussion_r2280804771
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/activation/nixos-init.nix b/nixos/tests/activation/nixos-init.nix
> @@ -0,0 +1,54 @@
> [...]
> +      virtualisation.useNixStoreImage = true;
> +
> +      system.nixos-init.enable = true;
> +      # Forcibly set this to only nodev.
> +      boot.nixStoreMountOpts = lib.mkForce [
> +        "nodev"
> +        "nosuid"
> +      ];

the comment doesn't match what you are actually doing here
