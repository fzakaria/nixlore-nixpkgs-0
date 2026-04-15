From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: update on 2026-04-15
Date: Wed, 15 Apr 2026 22:28:18 +0000
Message-ID: <510357.rc3089762267@nixpkgs.nixlore.dev>
In-Reply-To: <510357.patch.e6c4cf710334@nixpkgs.nixlore.dev>
References: <510357@nixpkgs.nixlore.dev> <510357.patch.e6c4cf710334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510357#discussion_r3089762267
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
> @@ -13116,12 +13103,12 @@ final: prev: {
> [...]
> +    version = "0-unstable-2026-04-04";
>      src = fetchFromGitHub {
>        owner = "salkin-mada";
>        repo = "openscad.nvim";
> -      rev = "a3533dee22bf1db5e3e0f04ba669a228364b53bf";
> -      hash = "sha256-ysvLVXx8P3NP8E7QRCFVT4aMTnhHo3KpW/AgRP0SYBs=";
> +      rev = "31c946cdc6895339ae523b9136a5017b0f7339aa";
> +      hash = "sha256-xmc9/g+tCWX8H1hm2BlKQsJKOUBCMQOFb7X0aKFMVoE=";

```
vimplugin-openscad.nvim-0-unstable> can't find file to patch at input line 5
vimplugin-openscad.nvim-0-unstable> Perhaps you used the wrong -p or --strip option?
vimplugin-openscad.nvim-0-unstable> The text leading up to this was:
vimplugin-openscad.nvim-0-unstable> --------------------------
vimplugin-openscad.nvim-0-unstable> |diff --git a/autoload/health/openscad_nvim.vim b/autoload/health/openscad_nvim.vim
vimplugin-openscad.nvim-0-unstable> |index d6d4b4c..9853877 100644
vimplugin-openscad.nvim-0-unstable> |--- a/autoload/health/openscad_nvim.vim
vimplugin-openscad.nvim-0-unstable> |+++ b/autoload/health/openscad_nvim.vim
vimplugin-openscad.nvim-0-unstable> --------------------------
vimplugin-openscad.nvim-0-unstable> File to patch:
vimplugin-openscad.nvim-0-unstable> Skip this patch? [y]
vimplugin-openscad.nvim-0-unstable> Skipping patch.
vimplugin-openscad.nvim-0-unstable> 1 out of 1 hunk ignored
vimplugin-openscad.nvim-0-unstable> patching file lua/openscad.lua
vimplugin-openscad.nvim-0-unstable> Hunk #1 FAILED at 126.
vimplugin-openscad.nvim-0-unstable> 1 out of 1 hunk FAILED -- saving rejects to file lua/openscad.lua.rej
```
