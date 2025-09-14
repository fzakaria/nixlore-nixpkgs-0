From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] pkgs/top-level/metrics.nix: tidy, speed up, and document what's happening in this file
Date: Sun, 14 Sep 2025 10:49:10 +0000
Message-ID: <442477.rc2347251346@nixpkgs.nixlore.dev>
In-Reply-To: <442477.patch.79feab6cff53@nixpkgs.nixlore.dev>
References: <442477@nixpkgs.nixlore.dev> <442477.patch.79feab6cff53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442477#discussion_r2347251346
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/metrics.nix b/pkgs/top-level/metrics.nix
> @@ -35,7 +35,6 @@ stdenvNoCC.mkDerivation {
>      runHook preInstall
>  
>      release="$nixpkgs/nixos/release.nix"
> -

Blank line removed in an earlier commit here and added back in in a later commit. No need to remove it here then.
