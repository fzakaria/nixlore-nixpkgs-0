From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lore, nixos/loreserver, nixosTests.loreserver: init at 0.8.4
Date: Sat, 27 Jun 2026 16:25:40 +0000
Message-ID: <532842.rc3486377423@nixpkgs.nixlore.dev>
In-Reply-To: <532842.rc3486300699@nixpkgs.nixlore.dev>
References: <532842@nixpkgs.nixlore.dev> <532842.rc3486300699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532842#discussion_r3486377423
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/lore/package.nix b/pkgs/by-name/lo/lore/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +      by Epic Games, optimized for projects that combine code with large
> +      binary assets, including games and entertainment.
> +    '';
> +    homepage = "https://lore.org/";
> +    changelog = "https://github.com/EpicGames/lore/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.mit;
> +    sourceProvenance = [ lib.sourceTypes.fromSource ];
> +    maintainers = [ lib.maintainers.jchw ];

Done
