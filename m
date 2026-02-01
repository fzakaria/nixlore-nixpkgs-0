From: "Kladki" <Kladki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rmpc: update website, install desktop file
Date: Sun, 01 Feb 2026 21:26:46 +0000
Message-ID: <486031.rc2751982808@nixpkgs.nixlore.dev>
In-Reply-To: <486031.rc2751967048@nixpkgs.nixlore.dev>
References: <486031@nixpkgs.nixlore.dev> <486031.rc2751967048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486031#discussion_r2751982808
X-GitHub-Login: Kladki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rm/rmpc/package.nix b/pkgs/by-name/rm/rmpc/package.nix
> @@ -38,12 +38,14 @@ rustPlatform.buildRustPackage rec {
>        --bash target/completions/rmpc.bash \
>        --fish target/completions/rmpc.fish \
>        --zsh target/completions/_rmpc
> +
> +    cp assets/rmpc.desktop $out/share/applications

Fixed.
