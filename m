From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ntpd-rs: cleanup, fetch upstream certificates patch
Date: Fri, 20 Mar 2026 00:29:57 +0000
Message-ID: <500513.rc2963419209@nixpkgs.nixlore.dev>
In-Reply-To: <500513.rc2943379964@nixpkgs.nixlore.dev>
References: <500513@nixpkgs.nixlore.dev> <500513.rc2943379964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500513#discussion_r2963419209
X-GitHub-Login: yzhou216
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

Because we are not using `cc`.
