From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resticprofile: 0.31.0 -> 0.33.1
Date: Thu, 13 Aug 2026 18:47:27 +0000
Message-ID: <508193.rc3778191872@nixpkgs.nixlore.dev>
In-Reply-To: <508193.rc3091291529@nixpkgs.nixlore.dev>
References: <508193@nixpkgs.nixlore.dev> <508193.rc3091291529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508193#discussion_r3778191872
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/resticprofile/package.nix b/pkgs/by-name/re/resticprofile/package.nix
> @@ -85,7 +91,10 @@ buildGoModule (finalAttrs: {
> [...]
>      ];
>      mainProgram = "resticprofile";
> -    maintainers = with lib.maintainers; [ tomasajt ];
> +    maintainers = with lib.maintainers; [
> +      tomasajt
> +      bbigras
> +    ];
>      platforms = lib.platforms.linux ++ lib.platforms.darwin;

The repo has a bunch of stuff for BSD, so I switched to `lib.platforms.unix`.
