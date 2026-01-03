From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fresh-editor: init at 0.1.67
Date: Sat, 03 Jan 2026 19:23:42 +0000
Message-ID: <475139.rc2659099468@nixpkgs.nixlore.dev>
In-Reply-To: <475139.rc2658883369@nixpkgs.nixlore.dev>
References: <475139@nixpkgs.nixlore.dev> <475139.rc2658883369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475139#discussion_r2659099468
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/fresh-editor/package.nix b/pkgs/by-name/fr/fresh-editor/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +    changelog = "https://github.com/sinelaw/fresh/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.gpl2Only;
> +    maintainers = with lib.maintainers; [
> +      chillcicada
> +      dwt
> +    ];
> +    mainProgram = "fresh";
> +    platforms = lib.platforms.linux ++ lib.platforms.darwin;

Applied. Thanks!
