From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fladder: 0.10.3 -> 0.11.0
Date: Tue, 08 Sep 2026 12:42:42 +0000
Message-ID: <558118.rc3957998301@nixpkgs.nixlore.dev>
In-Reply-To: <558118.patch.950673c912af@nixpkgs.nixlore.dev>
References: <558118@nixpkgs.nixlore.dev> <558118.patch.950673c912af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558118#discussion_r3957998301
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/fladder/package.nix b/pkgs/by-name/fl/fladder/package.nix
> @@ -88,15 +88,15 @@ let
>      passthru.updateScript = ./update.sh;
>  
>      meta = {
> -      description = "Simple Jellyfin Frontend built on top of Flutter";
> +      description = "A cross-platform Jellyfin Frontend built on top of Flutter";

Descriptions cannot start with an article. Please see the `meta.description` requirements. https://nixos.org/manual/nixpkgs/unstable/#var-meta-description
