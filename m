From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vellum: init at 0.6.0, nixos/vellum: init module
Date: Sat, 15 Aug 2026 02:04:33 +0000
Message-ID: <552415.rc3788202852@nixpkgs.nixlore.dev>
In-Reply-To: <552415.patch.256268f3fb92@nixpkgs.nixlore.dev>
References: <552415@nixpkgs.nixlore.dev> <552415.patch.256268f3fb92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552415#discussion_r3788202852
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vellum/package.nix b/pkgs/by-name/ve/vellum/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-ia7z/OPgejYXf0RTQs9era2Q8ZNCTnxDoLdfQ+XAUDU=";
> +  };
> +
> +  cargoHash = "sha256-kpTQzszEf/5cQJWKNtxyrKxaTkvWB/tNhqNQlC2zw+k=";
> +
> +  __structuredAttrs = true;
> +  strictDeps = true;

```suggestion
```
`strictDeps` comes by default with `buildRustPackage`
