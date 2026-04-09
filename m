From: "Titaniumtown" <Titaniumtown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/firefox-syncserver: add PostgreSQL backend support
Date: Thu, 09 Apr 2026 18:17:46 +0000
Message-ID: <501943.rc3059848204@nixpkgs.nixlore.dev>
In-Reply-To: <501943.rc3053556140@nixpkgs.nixlore.dev>
References: <501943@nixpkgs.nixlore.dev> <501943.rc3053556140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501943#discussion_r3059848204
X-GitHub-Login: Titaniumtown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/syncstorage-rs/package.nix b/pkgs/by-name/sy/syncstorage-rs/package.nix
> @@ -19,17 +23,23 @@ let
> [...]
> +    hash = "sha256-SBJE0IEgl7Efuu73n3HZQrFxYX+cn5UU5jrL4T5xzNw=";
> +  };
>  in
>  
>  rustPlatform.buildRustPackage (finalAttrs: {
>    pname = "syncstorage-rs";
> -  version = "0.21.1-unstable-2026-01-26";
> +  version = "0.21.1-unstable-2026-02-24";

Good catch. Updated to 0.22.2
