From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.pure-lua -> vimPlugins.moonlight
Date: Mon, 17 Nov 2025 00:19:11 +0000
Message-ID: <462405.rc2532349392@nixpkgs.nixlore.dev>
In-Reply-To: <462405.patch.d1a742be03a3@nixpkgs.nixlore.dev>
References: <462405@nixpkgs.nixlore.dev> <462405.patch.d1a742be03a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462405#discussion_r2532349392
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
> @@ -13131,8 +13131,8 @@ final: prev: {
>      meta.hydraPlatforms = [ ];
>    };
>  
> -  pure-lua = buildVimPlugin {
> -    pname = "pure-lua";
> +  moonlight = buildVimPlugin {
> +    pname = "moonlight";

The updater plugin will generate this

```suggestion
  moonlight-nvim = buildVimPlugin {
    pname = "moonlight-nvim";
```
