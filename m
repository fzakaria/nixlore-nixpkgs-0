From: "mrene" <mrene@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fresh-editor:init at 0.1.56
Date: Sat, 27 Dec 2025 05:05:30 +0000
Message-ID: <472278.rc2648878188@nixpkgs.nixlore.dev>
In-Reply-To: <472278.patch.412a90923fdf@nixpkgs.nixlore.dev>
References: <472278@nixpkgs.nixlore.dev> <472278.patch.412a90923fdf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472278#discussion_r2648878188
X-GitHub-Login: mrene
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/fresh-editor/package.nix b/pkgs/by-name/fr/fresh-editor/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +  meta = {
> +    description = "Terminal-based text editor with LSP support and TypeScript plugins";
> +    homepage = "https://github.com/sinelaw/fresh";
> +    changelog = "https://github.com/sinelaw/fresh/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.gpl2Only;
> +    maintainers = with lib.maintainers; [ randoneering ];
> +    mainProgram = "fresh";
> +    platforms = lib.platforms.linux;

darwin seems supported when looking at the upstream releases
