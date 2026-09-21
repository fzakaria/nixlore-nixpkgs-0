From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.undo-glow-nvim: init at v1.13.0
Date: Mon, 21 Sep 2026 17:58:19 +0000
Message-ID: <565595.rc4064940341@nixpkgs.nixlore.dev>
In-Reply-To: <565595.patch.4ace199b4257@nixpkgs.nixlore.dev>
References: <565595@nixpkgs.nixlore.dev> <565595.patch.4ace199b4257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565595#discussion_r4064940341
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
> @@ -18656,6 +18656,20 @@ final: prev: {
> [...]
> +    src = fetchFromGitHub {
> +      owner = "y3owk1n";
> +      repo = "undo-glow.nvim";
> +      tag = "v1.13.0";
> +      hash = "sha256-TpZlObtK+tasaGEDuQBcs7QdHzcM7LAnKD2oficFEF0=";
> +    };
> +    meta.homepage = "https://github.com/y3owk1n/undo-glow.nvim";
> +    meta.license = lib.meta.getLicenseFromSpdxId "Apache-2.0";

Are you sure you used the script to generate this PR?

https://nixos.org/manual/nixpkgs/unstable/#adding-new-plugins-to-nixpkgs

```suggestion
    meta.license = getLicenseFromSpdxId "Apache-2.0";
```
