From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] various: migrate applications/audio to by-name/ part 2
Date: Tue, 21 Oct 2025 13:10:31 +0000
Message-ID: <454032.rc2448198500@nixpkgs.nixlore.dev>
In-Reply-To: <454032.patch.490bc12f6de3@nixpkgs.nixlore.dev>
References: <454032@nixpkgs.nixlore.dev> <454032.patch.490bc12f6de3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454032#discussion_r2448198500
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/traverso/package.nix b/pkgs/by-name/tr/traverso/package.nix
> @@ -15,10 +15,10 @@
> [...]
>    libvorbis,
>    portaudio,
> -  qtbase,
>    wavpack,
> +  libsForQt5,
>  }:
> -mkDerivation {
> +stdenv.mkDerivation (finalAttrs: {

Unused, but should probably be used in `src`.
