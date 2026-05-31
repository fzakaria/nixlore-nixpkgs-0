From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mplayer: enable strictDeps and structuredAttrs, add versionCheckHook
Date: Sun, 31 May 2026 13:38:16 +0000
Message-ID: <526049.rc3330292684@nixpkgs.nixlore.dev>
In-Reply-To: <526049.patch.060ccf1e4033@nixpkgs.nixlore.dev>
References: <526049@nixpkgs.nixlore.dev> <526049.patch.060ccf1e4033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526049#discussion_r3330292684
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mplayer/default.nix b/pkgs/applications/video/mplayer/default.nix
> @@ -136,6 +138,7 @@ stdenv.mkDerivation {
>    depsBuildBuild = [ buildPackages.stdenv.cc ];
>    nativeBuildInputs = [
>      pkg-config
> +    libcaca # caca-config

this should probably be conditional on cacasupport
