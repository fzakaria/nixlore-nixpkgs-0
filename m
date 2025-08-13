From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] collectl: init at 4.3.20.1
Date: Wed, 13 Aug 2025 11:51:24 +0000
Message-ID: <433364.rc2273150277@nixpkgs.nixlore.dev>
In-Reply-To: <433364@nixpkgs.nixlore.dev>
References: <433364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433364#discussion_r2273150277
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/collectl/linux.nix b/pkgs/by-name/co/collectl/linux.nix
> @@ -0,0 +1,127 @@
> [...]
> +    meta
> +    passthru
> +    ;
> +
> +  src = fetchurl {
> +    url = "https://sourceforge.net/projects/collectl/files/collectl-${version}.src.tar.gz/download";
> +    name = "collectl-${version}.src.tar.gz";
> +    sha256 = "2187264d974b36a653c8a4b028ac6eeab23e1885f8b2563a33f06358f39889f1";

```suggestion
    hash = "sha256-IYcmTZdLNqZTyKSwKKxu6rI+GIX4slY6M/BjWPOYifE=";
```
The `sha256` [hash attribute](https://wiki.nixos.org/wiki/Nix_Hash) in fixed-output derivations has been replaced by the new `hash` attribute, which encourages the use of [SRI hashes](https://www.w3.org/TR/SRI/).
