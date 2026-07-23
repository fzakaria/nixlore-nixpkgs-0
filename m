From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calf: don't build gtk2 gui
Date: Thu, 23 Jul 2026 14:55:04 +0000
Message-ID: <544722.rc3639097708@nixpkgs.nixlore.dev>
In-Reply-To: <544722.rc3639045654@nixpkgs.nixlore.dev>
References: <544722@nixpkgs.nixlore.dev> <544722.rc3639045654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544722#discussion_r3639097708
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/calf/package.nix b/pkgs/by-name/ca/calf/package.nix
> @@ -33,21 +28,18 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    buildInputs = [
> -    cairo
>      expat
>      fftwSinglePrec
>      fluidsynth
> -    glib
> -    gtk2
> -    libjack2

looking at it closely, i don't see a reference in the source but it does seem like cmake is using it, so let's keep it. readded.
