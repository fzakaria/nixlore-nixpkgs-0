From: "yunfachi" <yunfachi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] feishin: 0.12.6 -> 0.20.0
Date: Mon, 04 Aug 2025 15:12:11 +0000
Message-ID: <428283.rc2251798213@nixpkgs.nixlore.dev>
In-Reply-To: <428283.patch.5a6811ccfe7b@nixpkgs.nixlore.dev>
References: <428283@nixpkgs.nixlore.dev> <428283.patch.5a6811ccfe7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428283#discussion_r2251798213
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/feishin/package.nix b/pkgs/by-name/fe/feishin/package.nix
> @@ -1,98 +1,82 @@
> [...]
> -  npmDepsHash = "sha256-lThh29prT/cHRrp2mEtUW4eeVfCtkk+54EPNUyGHyq8=";
> -
> -  npmFlags = [ "--legacy-peer-deps" ];
> -  makeCacheWritable = true;
> +  pnpmDeps = pnpm.fetchDeps {
> +    inherit (finalAttrs) pname version src;
> +    fetcherVersion = 1;
> +    hash = "sha256-1MGxrUcfvazxAubaYAsQuulUKm05opWOIC7oaLzjr7o=";

```suggestion
    hash = "sha256-4cbrK+3nFD2NgoaGoAQdQ0+/07WiUiFUAyJFOsge8X8=";
```
