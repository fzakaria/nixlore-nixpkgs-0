From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/42] various: fix builds and unbreak on darwin
Date: Sun, 01 Nov 2026 18:05:53 +0000
Message-ID: <581583.rc4436760780@nixpkgs.nixlore.dev>
In-Reply-To: <581583.patch.6771eae3f9df@nixpkgs.nixlore.dev>
References: <581583@nixpkgs.nixlore.dev> <581583.patch.6771eae3f9df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581583#discussion_r4436760780
X-GitHub-Login: sarahec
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

Revert the commit that did this, please (if possible).
