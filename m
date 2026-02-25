From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vesktop: fix darwin build
Date: Wed, 25 Feb 2026 22:42:23 +0000
Message-ID: <489725.rc2855874008@nixpkgs.nixlore.dev>
In-Reply-To: <489725.patch.10b2e953efcd@nixpkgs.nixlore.dev>
References: <489725@nixpkgs.nixlore.dev> <489725.patch.10b2e953efcd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489725#discussion_r2855874008
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vesktop/package.nix b/pkgs/by-name/ve/vesktop/package.nix
> @@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
>        ;
>      pnpm = pnpm_10;
>      fetcherVersion = 2;

Non blocking: you could replace it to fetcherVersion = 3 for better reproducibily, it'll require hash regeneration
