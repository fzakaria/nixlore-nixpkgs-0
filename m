From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.go-nvim: add guihua-lua to dependencies
Date: Wed, 07 Jan 2026 17:43:15 +0000
Message-ID: <477519.rc2669472075@nixpkgs.nixlore.dev>
In-Reply-To: <477519.patch.b07fb014ea5b@nixpkgs.nixlore.dev>
References: <477519@nixpkgs.nixlore.dev> <477519.patch.b07fb014ea5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477519#discussion_r2669472075
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -1399,6 +1402,47 @@ assertNoAdditions {
>      dependencies = [ self.guard-nvim ];
>    };
>  
> +  guihua-lua = super.guihua-lua.overrideAttrs (
> +    old:
> +    let
> +      fzy-lib = stdenv.mkDerivation {
> +        pname = "${old.pname}-fzy-lib";

```suggestion
        pname = "${old.pname}-libfzy";
```
