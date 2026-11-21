From: "trespaul" <trespaul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/problems: add problems.licenseless
Date: Sat, 21 Nov 2026 12:22:31 +0000
Message-ID: <588311.rc4652437940@nixpkgs.nixlore.dev>
In-Reply-To: <588311.rc4575643213@nixpkgs.nixlore.dev>
References: <588311@nixpkgs.nixlore.dev> <588311.rc4575643213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588311#discussion_r4652437940
X-GitHub-Login: trespaul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/problems.nix b/pkgs/stdenv/generic/problems.nix
> @@ -96,6 +96,18 @@ rec {
>          value.message = "This package has no declared maintainer, i.e. an empty `meta.maintainers` and `meta.teams` attribute.";
>        };
>      };
> +    licenseless = {
> +      manualAllowed = false;
> +      isUnique = false;

Seconded on behalf of docs team.
