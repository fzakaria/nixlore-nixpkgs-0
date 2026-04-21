From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {tor,mullvad}-browser: 15.0.9 -> 15.0.10, add maintainer
Date: Tue, 21 Apr 2026 14:47:31 +0000
Message-ID: <512076.rc3118286572@nixpkgs.nixlore.dev>
In-Reply-To: <512076.patch.dc326b6c252a@nixpkgs.nixlore.dev>
References: <512076@nixpkgs.nixlore.dev> <512076.patch.dc326b6c252a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512076#discussion_r3118286572
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/mullvad-browser/package.nix b/pkgs/by-name/mu/mullvad-browser/package.nix
> @@ -291,7 +291,7 @@ stdenv.mkDerivation rec {
>      inherit sources;
>      updateScript = callPackage ./update.nix {
>        inherit pname version meta;
> -      baseUrl = "https://cdn.mullvad.net/browser/";
> +      baseUrl = "https://dist.torproject.org/mullvadbrowser/";

This change seems ok, but also appears a bit arbitrary/surprising to me. The old URL gives me the same download listing, so I cannot follow what the motivation may be to prefer one over the other.
