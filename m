From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] nodePackages.coc-*: migrate from nodePackages
Date: Thu, 06 Nov 2025 17:42:22 +0000
Message-ID: <458970.rc2500102549@nixpkgs.nixlore.dev>
In-Reply-To: <458970.rc2497875105@nixpkgs.nixlore.dev>
References: <458970@nixpkgs.nixlore.dev> <458970.rc2497875105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458970#discussion_r2500102549
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/cocPlugins.nix b/pkgs/applications/editors/vim/plugins/cocPlugins.nix
> @@ -38,37 +72,199 @@ final: prev: {
> [...]
> +  coc-highlight = buildVimPlugin {
> +    inherit (coc-highlight) pname version meta;
> +    src = "${coc-highlight}/lib/node_modules/coc-highlight";
> +  };
> +
> +  coc-html = buildVimPlugin {
> +    inherit (coc-html) pname version meta;
> +    src = "${coc-html}/lib/node_modules/coc-html";

Good call! Done.
