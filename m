From: "rwxae" <rwxae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zellijPlugins.room: init at 1.2.1
Date: Mon, 07 Sep 2026 00:58:44 +0000
Message-ID: <560732.rc3945858239@nixpkgs.nixlore.dev>
In-Reply-To: <560732.rc3945832343@nixpkgs.nixlore.dev>
References: <560732@nixpkgs.nixlore.dev> <560732.rc3945832343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560732#discussion_r3945858239
X-GitHub-Login: rwxae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zellij/plugins/rust/room.nix b/pkgs/by-name/ze/zellij/plugins/rust/room.nix
> @@ -0,0 +1,27 @@
> [...]
> +  };
> +
> +  cargoHash = "sha256-CtaMzE72YV/DPPhjxL6LCvA03J8MneSOnMdy4mkyXvE=";
> +
> +  meta = {
> +    description = "A Zellij plugin for quickly searching and switching between tabs";
> +    homepage = "https://github.com/rvcas/room";
> +    changelog = "https://github.com/rvcas/room/releases/tag/v${finalAttrs.src.tag}";

My bad, thanks for pointing out!
