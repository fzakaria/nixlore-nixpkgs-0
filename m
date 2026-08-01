From: "WitteShadovv" <WitteShadovv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] portmaster: init at 2.2.1; nixos/portmaster: init
Date: Sat, 01 Aug 2026 06:47:00 +0000
Message-ID: <442904.rc3694843166@nixpkgs.nixlore.dev>
In-Reply-To: <442904.rc3694122972@nixpkgs.nixlore.dev>
References: <442904@nixpkgs.nixlore.dev> <442904.rc3694122972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442904#discussion_r3694843166
X-GitHub-Login: WitteShadovv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/portmaster.nix b/nixos/modules/services/networking/portmaster.nix
> @@ -0,0 +1,911 @@
> [...]
> +        )
> +      )
> +    );
> +
> +  defaultPackageRoots = {
> +    brave = "opt/brave.com/brave";
> +    librewolf = "lib/librewolf";
> +  };

Good catch, here some of my testing packages leaked through
