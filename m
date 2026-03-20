From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ntpd-rs: cleanup, fetch upstream certificates patch
Date: Fri, 20 Mar 2026 03:52:36 +0000
Message-ID: <500513.rc2963812817@nixpkgs.nixlore.dev>
In-Reply-To: <500513.rc2943379964@nixpkgs.nixlore.dev>
References: <500513@nixpkgs.nixlore.dev> <500513.rc2943379964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500513#discussion_r2963812817
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nt/ntpd-rs/package.nix b/pkgs/by-name/nt/ntpd-rs/package.nix
> @@ -1,14 +1,14 @@
> [...]
> -  nixosTests,
> +  lib,
>    nix-update-script,
> -  testers,
> +  nixosTests,
> +  pandoc,
> +  rustPlatform,
> +  stdenvNoCC,

I mean....the compiler is already pulled into the build. And even if it wasn't, using regular string variables from the regular stdenv still wouldn't pull it in. This change has no functional purpose
