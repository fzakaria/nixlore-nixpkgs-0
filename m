From: "thetayloredman" <thetayloredman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/42] various: fix builds and unbreak on darwin
Date: Sun, 01 Nov 2026 20:05:27 +0000
Message-ID: <581583.rc4437141730@nixpkgs.nixlore.dev>
In-Reply-To: <581583.rc4436760780@nixpkgs.nixlore.dev>
References: <581583@nixpkgs.nixlore.dev> <581583.rc4436760780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581583#discussion_r4437141730
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/coan/package.nix b/pkgs/by-name/co/coan/package.nix
> @@ -48,7 +48,5 @@ stdenv.mkDerivation (finalAttrs: {
>      homepage = "https://coan2.sourceforge.net/";
>      license = lib.licenses.bsd3;
>      platforms = lib.platforms.all;
> -    # The last successful Darwin Hydra build was in 2024
> -    broken = stdenv.hostPlatform.isDarwin;

This package was also broken alongside others, in cdc8050f8e0c.
