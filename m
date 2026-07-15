From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ninjabrain-bot: init at 1.5.2
Date: Wed, 15 Jul 2026 13:58:42 +0000
Message-ID: <531299.rc3587879772@nixpkgs.nixlore.dev>
In-Reply-To: <531299.rc3447255527@nixpkgs.nixlore.dev>
References: <531299@nixpkgs.nixlore.dev> <531299.rc3447255527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531299#discussion_r3587879772
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/ninjabrain-bot/package.nix b/pkgs/by-name/ni/ninjabrain-bot/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Stronghold calculator for Minecraft speedrunning";
> +    homepage = "https://github.com/Ninjabrain1/Ninjabrain-Bot";
> +    changelog = "https://github.com/Ninjabrain1/Ninjabrain-Bot/releases/tag/${finalAttrs.version}";

Inclined to merge this once this is fixed.
