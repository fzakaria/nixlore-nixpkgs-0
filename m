From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.hermes-nvim: init at 0.12.1
Date: Wed, 29 Jul 2026 12:06:37 +0000
Message-ID: <546167.rc3674021297@nixpkgs.nixlore.dev>
In-Reply-To: <546167.patch.3d1ce5f5e071@nixpkgs.nixlore.dev>
References: <546167@nixpkgs.nixlore.dev> <546167.patch.3d1ce5f5e071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546167#discussion_r3674021297
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/non-generated/hermes-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/hermes-nvim/default.nix
> @@ -0,0 +1,146 @@
> [...]
> +    installPhase = "true";
> +    outputHashMode = "recursive";
> +    outputHash = "sha256-N8eyv3wcohj0l/giOmwzwy3drduhHhA/klFYqffmHQ0=";
> +  };
> +in
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "hermes-nvim";
> +  inherit version src;

```suggestion
  inherit version src;
  __structuredAttrs = true;
```
