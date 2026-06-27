From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lore, nixos/loreserver, nixosTests.loreserver: init at 0.8.4
Date: Sat, 27 Jun 2026 16:28:25 +0000
Message-ID: <532842.rc3486380595@nixpkgs.nixlore.dev>
In-Reply-To: <532842.rc3486308638@nixpkgs.nixlore.dev>
References: <532842@nixpkgs.nixlore.dev> <532842.rc3486308638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532842#discussion_r3486380595
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/lore/package.nix b/pkgs/by-name/lo/lore/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +      Lore is a centralized, content-addressed version control system created
> +      by Epic Games, optimized for projects that combine code with large
> +      binary assets, including games and entertainment.
> +    '';
> +    homepage = "https://lore.org/";
> +    changelog = "https://github.com/EpicGames/lore/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.mit;
> +    sourceProvenance = [ lib.sourceTypes.fromSource ];

I copied this from other recent derivations. Seems benign at worst; unfortunately even explicitly adding this isn't a signal that there's not anything other than `fromSource` provenance, but at least by signaling this we are explicitly saying it's all we're aware of.
