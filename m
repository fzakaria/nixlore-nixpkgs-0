From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] criterion: 2.4.3 -> 2.5.0; boxfort: 0.1.5 -> 0.1.9
Date: Mon, 19 Oct 2026 21:00:25 +0000
Message-ID: <575983.rc4318819295@nixpkgs.nixlore.dev>
In-Reply-To: <575983.rc4318219160@nixpkgs.nixlore.dev>
References: <575983@nixpkgs.nixlore.dev> <575983.rc4318219160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575983#discussion_r4318819295
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/criterion/tests/001-version.nix b/pkgs/by-name/cr/criterion/tests/001-version.nix
> @@ -3,23 +3,26 @@
>    pkg-config,
>    criterion,
>  }:
> -stdenv.mkDerivation rec {
> -  name = "version-tester";
> +stdenv.mkDerivation (finalAttrs: {

yeah it does not longer has an use because i inlined all the names
