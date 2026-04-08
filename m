From: "ntninja" <ntninja@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/firefox-syncserver: add PostgreSQL backend support
Date: Wed, 08 Apr 2026 19:00:17 +0000
Message-ID: <501943.rc3053556140@nixpkgs.nixlore.dev>
In-Reply-To: <501943.patch.c2c2e67f864d@nixpkgs.nixlore.dev>
References: <501943@nixpkgs.nixlore.dev> <501943.patch.c2c2e67f864d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501943#discussion_r3053556140
X-GitHub-Login: ntninja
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

```suggestion
  version = "0.22.1";
```

And update hashes, PostgreSQL support is no longer experimental.
