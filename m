From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyperion-ng: 2.0.16 -> 2.1.1
Date: Mon, 06 Oct 2025 12:30:09 +0000
Message-ID: <445903.rc2406020117@nixpkgs.nixlore.dev>
In-Reply-To: <445903.patch.db4f22badaaf@nixpkgs.nixlore.dev>
References: <445903@nixpkgs.nixlore.dev> <445903.patch.db4f22badaaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445903#discussion_r2406020117
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/hyperion-ng/default.nix b/pkgs/applications/video/hyperion-ng/default.nix
> @@ -42,17 +45,20 @@ stdenv.mkDerivation rec {
> [...]
>      hidapi
> +    libftdi1
>      libusb1
>      libX11
>      libxcb
>      libXrandr
>      flatbuffers
> +    git

Do we link against git? if not it should go to nativeBuildInputs. Also we should probably use gitMinimal
