From: "ManUtopiK" <ManUtopiK@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] webcamize: init at 2.0.1
Date: Thu, 11 Dec 2025 21:57:03 +0000
Message-ID: <466081.rc2612194938@nixpkgs.nixlore.dev>
In-Reply-To: <466081.rc2572926767@nixpkgs.nixlore.dev>
References: <466081@nixpkgs.nixlore.dev> <466081.rc2572926767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466081#discussion_r2612194938
X-GitHub-Login: ManUtopiK
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/webcamize/package.nix b/pkgs/by-name/we/webcamize/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  pkg-config,
> +  makeWrapper,
> +  ffmpeg,
> +  libgphoto2,
> +  kmod,
> +}:
> +
> +stdenv.mkDerivation rec {

Just pushed a commit to use `finalAttrs` instead of `rec`.
