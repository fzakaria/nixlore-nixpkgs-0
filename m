From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nerdctl: 1.7.7 -> 2.2.0
Date: Wed, 12 Nov 2025 05:58:11 +0000
Message-ID: <459211.rc2516968321@nixpkgs.nixlore.dev>
In-Reply-To: <459211.rc2515976248@nixpkgs.nixlore.dev>
References: <459211@nixpkgs.nixlore.dev> <459211.rc2515976248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459211#discussion_r2516968321
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nerdctl/package.nix b/pkgs/by-name/ne/nerdctl/package.nix
> @@ -53,23 +60,44 @@ buildGoModule rec {
> [...]
>      license = lib.licenses.asl20;
>      maintainers = with lib.maintainers; [
>        developer-guy
>        jk
>      ];
> -    platforms = lib.platforms.linux;
> +
> +    # Background for this clarification: https://github.com/NixOS/nixpkgs/pull/354002/files#r2021031543

Sounds good, thanks for catch :+1: https://github.com/NixOS/nixpkgs/pull/459211/commits/880806570b827aaafb8fdbf28773ed4438894414
