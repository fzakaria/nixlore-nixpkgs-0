From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] tytanic: improve package file structure and add maintainers
Date: Fri, 16 Oct 2026 20:55:58 +0000
Message-ID: <485667.rc4299265793@nixpkgs.nixlore.dev>
In-Reply-To: <485667.patch.9aa5e2697b26@nixpkgs.nixlore.dev>
References: <485667@nixpkgs.nixlore.dev> <485667.patch.9aa5e2697b26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485667#discussion_r4299265793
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

Please split the additions to `meta.maintainers` into separate commits: `tytanic: add <name> to maintainers`.
