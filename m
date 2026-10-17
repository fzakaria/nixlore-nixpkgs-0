From: "shamil2" <shamil2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencode, opencode-desktop: 1.19.0 -> 2.0.32
Date: Sat, 17 Oct 2026 11:08:17 +0000
Message-ID: <569770.rc4302451065@nixpkgs.nixlore.dev>
In-Reply-To: <569770.rc4299662386@nixpkgs.nixlore.dev>
References: <569770@nixpkgs.nixlore.dev> <569770.rc4299662386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569770#discussion_r4302451065
X-GitHub-Login: shamil2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode-desktop/package.nix b/pkgs/by-name/op/opencode-desktop/package.nix
> @@ -187,6 +194,11 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
> -    maintainers = with lib.maintainers; [ xiaoxiangmoe ];
> +    maintainers = with lib.maintainers; [
> +      delafthi
> +      DuskyElf
> +      graham33
> +      xiaoxiangmoe
> +    ];
>    };

Done, inherited `maintainers` directly from `opencode.meta`.
