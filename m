From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] vikunja: 2.7.1 -> 2.8.0
Date: Thu, 05 Nov 2026 22:31:20 +0000
Message-ID: <583805.rc4486853492@nixpkgs.nixlore.dev>
In-Reply-To: <583805.patch.ad82d367ce2b@nixpkgs.nixlore.dev>
References: <583805@nixpkgs.nixlore.dev> <583805.patch.ad82d367ce2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583805#discussion_r4486853492
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vikunja/frontend.nix b/pkgs/by-name/vi/vikunja/frontend.nix
> @@ -26,7 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
>        ;
>      pnpm = pnpm_10_latest;
>      fetcherVersion = 3;
> -    hash = "sha256-sYExFie9w5lEzIx21Y6QNrdDAw0Bf3GWyosokIn1xhc=";
> +    hash = "sha256-iL1+zo35XLfcWEi/lAJdSwMh90hXjO9kwD6vR+rQ6yQ=";

This hash is different than master's. Neither pnpm_10_latest, nor pnpm_12 (vikunja on master), generated the same hash that master vikunja.frontend has. I opted to keep the diff smaller and leave 26.05 on pnpm_10_latest.
