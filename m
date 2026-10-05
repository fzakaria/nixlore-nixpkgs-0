From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.atlas-nvim: init at 0.7.13
Date: Mon, 05 Oct 2026 20:15:39 +0000
Message-ID: <570585.rc4188312950@nixpkgs.nixlore.dev>
In-Reply-To: <570585.patch.1bf2d507767b@nixpkgs.nixlore.dev>
References: <570585@nixpkgs.nixlore.dev> <570585.patch.1bf2d507767b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570585#discussion_r4188312950
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -249,6 +250,15 @@ assertNoAdditions {
> [...]
>  
> +  atlas-nvim = super.atlas-nvim.overrideAttrs {
> +    runtimeDeps = [
> +      curl
> +      git
> +      gh
> +    ];
> +    nvimRequireCheck = "atlas";

```suggestion
    checkInputs = with self; [
      fzf-lua
      snacks-nvim
    ];
```
