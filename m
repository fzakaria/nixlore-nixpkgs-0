From: "philocalyst" <philocalyst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {hister,nixos/hister,nixosTests.hister}: init at 0.17.0
Date: Sun, 19 Jul 2026 15:36:12 +0000
Message-ID: <512162.rc3610845471@nixpkgs.nixlore.dev>
In-Reply-To: <512162.patch.f5087b90fbe2@nixpkgs.nixlore.dev>
References: <512162@nixpkgs.nixlore.dev> <512162.patch.f5087b90fbe2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512162#discussion_r3610845471
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hi/hister/package.nix b/pkgs/by-name/hi/hister/package.nix
> @@ -0,0 +1,103 @@
> +{
> +  lib,
> +  buildGoModule,
> +  buildNpmPackage,
> +  fetchFromGitHub,
> +  nodejs_22,
> +  sqlite,
> +  yt-dlp,

Sorry to bikeshed, but have you tried yt-dlp-light? That would be preferred if it works for this use-case.
