From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vesktop: fix darwin build
Date: Thu, 26 Feb 2026 02:47:31 +0000
Message-ID: <489725.rc2856599288@nixpkgs.nixlore.dev>
In-Reply-To: <489725.rc2855874008@nixpkgs.nixlore.dev>
References: <489725@nixpkgs.nixlore.dev> <489725.rc2855874008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489725#discussion_r2856599288
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vesktop/package.nix b/pkgs/by-name/ve/vesktop/package.nix
> @@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
>        ;
>      pnpm = pnpm_10;
>      fetcherVersion = 2;

Already working on this 😉
