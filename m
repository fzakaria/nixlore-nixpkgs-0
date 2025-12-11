From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.lsp-format-modifications-nvim: init at 2025-12-11
Date: Thu, 11 Dec 2025 21:46:51 +0000
Message-ID: <469822.rc2612171414@nixpkgs.nixlore.dev>
In-Reply-To: <469822.patch.f06b022214e4@nixpkgs.nixlore.dev>
References: <469822@nixpkgs.nixlore.dev> <469822.patch.f06b022214e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469822#discussion_r2612171414
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
> @@ -7769,6 +7769,19 @@ final: prev: {
>      meta.hydraPlatforms = [ ];
>    };
>  
> +  lsp-format-modifications-nvim = buildVimPlugin {
> +    pname = "lsp-format-modifications.nvim";
> +    version = "2025-07-05";

```suggestion
    version = "0-unstable-2025-07-05";
```
