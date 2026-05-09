From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpantom-lsp: init at 0.7.0
Date: Sat, 09 May 2026 22:09:36 +0000
Message-ID: <504192.rc3213962084@nixpkgs.nixlore.dev>
In-Reply-To: <504192.patch.0b46bb1b0a91@nixpkgs.nixlore.dev>
References: <504192@nixpkgs.nixlore.dev> <504192.patch.0b46bb1b0a91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504192#discussion_r3213962084
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/phpantom-lsp/package.nix b/pkgs/by-name/ph/phpantom-lsp/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +    homepage = "https://github.com/AJenbo/phpantom_lsp";
> +    license = lib.licenses.mit;
> +    mainProgram = "phpantom_lsp";
> +    maintainers = with lib.maintainers; [ nanoyaki ];
> +    platforms = lib.platforms.darwin ++ [
> +      "aarch64-linux"
> +      "x86_64-linux"
> +      "x86_64-windows"

Is there any reason why other `*-linux` platforms wouldn't work with this?
