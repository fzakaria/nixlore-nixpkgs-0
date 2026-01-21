From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openroad: 2.0-unstable-2025-03-01 -> 26Q1
Date: Wed, 21 Jan 2026 11:05:01 +0000
Message-ID: <477789.rc2712072188@nixpkgs.nixlore.dev>
In-Reply-To: <477789.rc2711949372@nixpkgs.nixlore.dev>
References: <477789@nixpkgs.nixlore.dev> <477789.rc2711949372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477789#discussion_r2712072188
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openroad/package.nix b/pkgs/by-name/op/openroad/package.nix
> @@ -88,52 +89,62 @@ stdenv.mkDerivation rec {
> [...]
>    installCheckPhase = ''
>      runHook preInstallCheck
> -
>      $out/bin/openroad -version
> -    $out/bin/sta -version
> -
>      runHook postInstallCheck
>    '';

I guess it was to check both programs, openroad and sta. I changed to versionCheckHook, smoke testing openroad seems enough.
