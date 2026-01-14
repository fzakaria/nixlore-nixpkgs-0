From: "JuneStepp" <JuneStepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ankiAddons.anki-draw: init at v1.2.2
Date: Wed, 14 Jan 2026 20:16:25 +0000
Message-ID: <479716.rc2691900616@nixpkgs.nixlore.dev>
In-Reply-To: <479716.patch.9ba7fd7d5354@nixpkgs.nixlore.dev>
References: <479716@nixpkgs.nixlore.dev> <479716.patch.9ba7fd7d5354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479716#discussion_r2691900616
X-GitHub-Login: JuneStepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anki/addons/anki-draw/default.nix b/pkgs/by-name/an/anki/addons/anki-draw/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    hash = "sha256-snLYfujXXRake0QVvEUv5nm9VSFY9CUheX1AdZpISds=";
> +  };
> +  sourceRoot = "${finalAttrs.src.name}/AnkiDraw";
> +  passthru.updateScript = nix-update-script { };
> +  meta = {
> +    description = "Draw and write using mouse and stylus with pressure support";
> +    homepage = "https://github.com/Rytisgit/Anki-StylusDraw";
> +    license = lib.licenses.gpl3Only;

It's or later. See https://github.com/Rytisgit/Anki-StylusDraw/blob/dd8c82b670ff3fabec5e1035405b7afa796c38e9/AnkiDraw/__init__.py#L20
