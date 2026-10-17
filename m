From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] tytanic: improve package file structure and add maintainers
Date: Sat, 17 Oct 2026 11:40:09 +0000
Message-ID: <485667.rc4302526557@nixpkgs.nixlore.dev>
In-Reply-To: <485667.rc4299265793@nixpkgs.nixlore.dev>
References: <485667@nixpkgs.nixlore.dev> <485667.rc4299265793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485667#discussion_r4302526557
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/tytanic/package.nix b/pkgs/by-name/ty/tytanic/package.nix
> @@ -65,19 +68,23 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>      ];
>      mainProgram = "tt";
> -    maintainers = with lib.maintainers; [ apcamargo ];
> +    maintainers = with lib.maintainers; [
> +      andrew15-5
> +      apcamargo
> +      tingerrr
> +    ];

This falls under "Create one commit for each logical unit." for me. Adding new maintainers and refactoring the rest of the derivation are unrelated changes imo. The reason we do this is so that we can easily revert individual changes if they cause problems.
