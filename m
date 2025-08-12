From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sccache: add distributed features (dist-client, dist-server)
Date: Tue, 12 Aug 2025 23:25:21 +0000
Message-ID: <433155.rc2271567557@nixpkgs.nixlore.dev>
In-Reply-To: <433155.patch.22b7bcb53726@nixpkgs.nixlore.dev>
References: <433155@nixpkgs.nixlore.dev> <433155.patch.22b7bcb53726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433155#discussion_r2271567557
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/sccache/package.nix b/pkgs/by-name/sc/sccache/package.nix
> @@ -19,13 +20,14 @@ rustPlatform.buildRustPackage rec {
>  
>    cargoHash = "sha256-1kfKBN4uRbU5LjbC0cLgMqoGnOSEAdC0S7EzXlfaDPo=";
>  
> -  nativeBuildInputs = [
> -    pkg-config
> -  ];
> -  buildInputs = [
> -    openssl

This diff is unnecessary. `nixfmt` 1.0.0 shouldn't collapse these lists to 1 line each.
