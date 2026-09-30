From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdht: init at 0.28
Date: Wed, 30 Sep 2026 12:13:15 +0000
Message-ID: <568362.rc4144430508@nixpkgs.nixlore.dev>
In-Reply-To: <568362.rc4144342829@nixpkgs.nixlore.dev>
References: <568362@nixpkgs.nixlore.dev> <568362.rc4144342829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568362#discussion_r4144430508
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libdht/package.nix b/pkgs/by-name/li/libdht/package.nix
> @@ -0,0 +1,47 @@
> +{
> +  lib,
> +  stdenv,
> +  fetchFromGitHub,
> +}:
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "libdht";

> For a few different projects. Most recently for [this software](https://github.com/dangowrt/comrade?rgh-link-date=2026-09-30T12%3A08%3A34Z) which I will be opening a PR to add after this and libjuice get merged.

CC me to that PR too please!
