From: "PhiliPdB" <PhiliPdB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rapidraw: 1.5.2 -> 1.5.3
Date: Sat, 11 Apr 2026 10:10:56 +0000
Message-ID: <508762.rc3067878036@nixpkgs.nixlore.dev>
In-Reply-To: <508762.rc3067876004@nixpkgs.nixlore.dev>
References: <508762@nixpkgs.nixlore.dev> <508762.rc3067876004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508762#discussion_r3067878036
X-GitHub-Login: PhiliPdB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rapidraw/package.nix b/pkgs/by-name/ra/rapidraw/package.nix
> @@ -58,11 +58,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      '';

Hmmm it doesn't show that well here... But essentially `src.fetchSubmodules` and `src.postFetch` are not needed anymore.
