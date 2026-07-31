From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.kenjutu: init at 0.2.4
Date: Fri, 31 Jul 2026 23:46:16 +0000
Message-ID: <547493.rc3693969897@nixpkgs.nixlore.dev>
In-Reply-To: <547493.patch.abf51656f8eb@nixpkgs.nixlore.dev>
References: <547493@nixpkgs.nixlore.dev> <547493.patch.abf51656f8eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547493#discussion_r3693969897
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/non-generated/kenjutu-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/kenjutu-nvim/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +    inherit hash;
> +  };
> +
> +  kjn-rust = rustPlatform.buildRustPackage {
> +    pname = "kenjutu-kjn";
> +    inherit version src cargoHash;
> +
> +    __structuredAttrs = true;

```suggestion
    inherit version src;

    __structuredAttrs = true;
    
    cargoHash = "sha256-eND52/L3kPuuqND7fF7eiOs0nWikFWcGDT2eG2m6+Ho=";
```
