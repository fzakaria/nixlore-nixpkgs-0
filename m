From: "Misaka13514" <Misaka13514@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freerouting: 2.2.2 -> 2.2.3
Date: Mon, 11 May 2026 01:28:16 +0000
Message-ID: <518902.rc3215906775@nixpkgs.nixlore.dev>
In-Reply-To: <518902.rc3215899990@nixpkgs.nixlore.dev>
References: <518902@nixpkgs.nixlore.dev> <518902.rc3215899990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518902#discussion_r3215906775
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freerouting/package.nix b/pkgs/by-name/fr/freerouting/package.nix
> @@ -60,9 +60,6 @@ stdenv.mkDerivation (finalAttrs: {
>    gradleFlags = [ "--no-configuration-cache" ];
>  
>    postPatch = ''

Build works on newer version of deps.
