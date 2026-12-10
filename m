From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sis: init at 1.0.1
Date: Thu, 10 Dec 2026 09:08:34 +0000
Message-ID: <600240.rc4869897075@nixpkgs.nixlore.dev>
In-Reply-To: <600240.patch.33b8ef4a4550@nixpkgs.nixlore.dev>
References: <600240@nixpkgs.nixlore.dev> <600240.patch.33b8ef4a4550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600240#discussion_r4869897075
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210090834.CtQqudZ37wYpikGZURMcv6F2oVQsG9EZUephPAaIXr4@z>

> diff --git a/pkgs/by-name/si/sis/package.nix b/pkgs/by-name/si/sis/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  src = fetchCrate {
> +    inherit (finalAttrs) pname version;
> +    hash = "sha256-g8GKVXiYoTp7RUO54U20JloqbvSsCrBQmeYzBVeUqug=";
> +  };
> +
> +  cargoHash = "sha256-zDLg9aEWn35ux9GZz9dSKQEjK/mvCfDEKjrL1LqCWng=";
> +
> +  __structuredAttrs = true;

also set `strictDeps = true;`
