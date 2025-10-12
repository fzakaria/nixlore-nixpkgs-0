From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] config, fetchNpmDeps: add npmRegistryOverrides
Date: Sun, 12 Oct 2025 03:50:23 +0000
Message-ID: <447451.rc2423318870@nixpkgs.nixlore.dev>
In-Reply-To: <447451.patch.712a4af338eb@nixpkgs.nixlore.dev>
References: <447451@nixpkgs.nixlore.dev> <447451.patch.712a4af338eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447451#discussion_r2423318870
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
> @@ -139,6 +139,33 @@ let
> [...]
> +      description = ''
> +        The default NPM registry overrides for all `fetchNpmDeps` calls, as an attribute set.
> +
> +        For each attribute, all files fetched from the host corresponding to the name will instead be fetched from the host (and sub-path) specified in the value.
> +
> +        For example, an override like `"registry.npmjs.org" = "my-mirror.local/registry.npmjs.org"` will replace a URL like `https://registry.npmjs.org/foo.tar.gz` with `https://my-mirror.local/registry.npmjs.org/foo.tar.gz`.
> +
> +        To set the string directly, see [`npmRegistryOverridesString`)](#opt-npmRegistryOverridesString).

```suggestion
        To set the string directly, see [`npmRegistryOverridesString`](#opt-npmRegistryOverridesString).
```

spurious closing parenthesis
