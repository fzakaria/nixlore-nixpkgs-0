From: "MarcelCoding" <MarcelCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flare-signal: 0.22.7 -> 0.22.8
Date: Tue, 10 Nov 2026 15:12:12 +0000
Message-ID: <585659.rc4526613661@nixpkgs.nixlore.dev>
In-Reply-To: <585659.patch.019baa991ad6@nixpkgs.nixlore.dev>
References: <585659@nixpkgs.nixlore.dev> <585659.patch.019baa991ad6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585659#discussion_r4526613661
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flare-signal/package.nix b/pkgs/by-name/fl/flare-signal/package.nix
> @@ -53,12 +56,15 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    buildInputs = [
> +    aws-lc
>      gtksourceview5
>      libadwaita
>      libsecret
>      libspelling
>      openssl
>      protobuf

fyi: when i enabled `strictDeps` protobuf should be moved to nativeBuildInputs
