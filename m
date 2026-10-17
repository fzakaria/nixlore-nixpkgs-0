From: "Andrew15-5" <Andrew15-5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] tytanic: improve package file structure and add maintainers
Date: Sat, 17 Oct 2026 08:31:03 +0000
Message-ID: <485667.rc4302055641@nixpkgs.nixlore.dev>
In-Reply-To: <485667.rc4299265793@nixpkgs.nixlore.dev>
References: <485667@nixpkgs.nixlore.dev> <485667.rc4299265793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485667#discussion_r4302055641
X-GitHub-Login: Andrew15-5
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

I can't find this explicitly being mentioned in the docs, and you don't need to do that if you `init` a package, AFAIK. Apart from doing "one thing at a time" spirit (right?), maybe this should be added in the docs. I can add that.
