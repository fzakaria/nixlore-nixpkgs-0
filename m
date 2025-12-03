From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] murmure: init at 1.9.0
Date: Wed, 03 Dec 2025 09:13:00 +0000
Message-ID: <455882.rc2584256390@nixpkgs.nixlore.dev>
In-Reply-To: <455882.rc2581507753@nixpkgs.nixlore.dev>
References: <455882@nixpkgs.nixlore.dev> <455882.rc2581507753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455882#discussion_r2584256390
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/murmure/package.nix b/pkgs/by-name/mu/murmure/package.nix
> @@ -0,0 +1,114 @@
> [...]
> +  meta = {
> +    description = "Privacy-first and free Speech-to-Text";
> +    homepage = "https://github.com/Kieirra/murmure";
> +    changelog = "https://github.com/Kieirra/murmure/releases/tag/${finalAttrs.version}";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = with lib.maintainers; [ GaetanLepage ];
> +    mainProgram = "murmure";
> +    platforms = lib.platforms.all;

No, if you don't set it, `rustPlatform.buildRustPackage` will set it to the platforms available to rust
