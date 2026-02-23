From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] reaction: 2.2.1 -> 2.3.0; reaction-plugins: init
Date: Mon, 23 Feb 2026 12:44:11 +0000
Message-ID: <490062.rc2840676175@nixpkgs.nixlore.dev>
In-Reply-To: <490062.rc2840535138@nixpkgs.nixlore.dev>
References: <490062@nixpkgs.nixlore.dev> <490062.rc2840535138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490062#discussion_r2840676175
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/reaction/package.nix b/pkgs/by-name/re/reaction/package.nix
> @@ -40,13 +49,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +
>    cargoTestFlags = [
>      # Skip integration tests for the same reason
>      "--lib"
>    ];
>  
>    postInstall = ''
> -    installBin $releaseDir/ip46tables $releaseDir/nft46

Yes, it is deprecated in the new release, https://framagit.org/ppom/reaction/-/releases/v2.3.0#ip46tables-and-nft46-removal
