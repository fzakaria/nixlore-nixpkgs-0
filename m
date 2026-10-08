From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] photocraft: init at 0.16.0
Date: Thu, 08 Oct 2026 18:37:22 +0000
Message-ID: <571418.rc4222786533@nixpkgs.nixlore.dev>
In-Reply-To: <571418.patch.f904ea2c9bfe@nixpkgs.nixlore.dev>
References: <571418@nixpkgs.nixlore.dev> <571418.patch.f904ea2c9bfe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571418#discussion_r4222786533
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/photocraft/package.nix b/pkgs/by-name/ph/photocraft/package.nix
> @@ -0,0 +1,120 @@
> [...]
> +    changelog = "https://github.com/storytold/photocraft/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.OR [
> +      lib.licenses.mit
> +      lib.licenses.asl20
> +    ];
> +    maintainers = with lib.maintainers; [ cleboost ];
> +    mainProgram = "photocraft";
> +    platforms = lib.platforms.unix;

photocraft actually works on Windows too; I'd just say `platforms = lib.platforms.all` or `platforms = rustc.meta.platforms`.
