From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.lsp-format-modifications-nvim: init at 2025-12-11
Date: Thu, 11 Dec 2025 10:26:16 +0000
Message-ID: <469822.rc2610035137@nixpkgs.nixlore.dev>
In-Reply-To: <469822.patch.f06b022214e4@nixpkgs.nixlore.dev>
References: <469822@nixpkgs.nixlore.dev> <469822.patch.f06b022214e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469822#discussion_r2610035137
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
> @@ -7873,6 +7769,19 @@ final: prev: {
>      meta.hydraPlatforms = [ ];
>    };
>  
> +  lsp-format-modifications-nvim = buildVimPlugin {

How are `pyroveil` and `lsp-format-modifications-nvim` related? If they are not, they should go to separate PRs
