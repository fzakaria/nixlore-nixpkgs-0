From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: more discoverability for plugin type option
Date: Tue, 18 Aug 2026 07:07:49 +0000
Message-ID: <552442.rc3801787227@nixpkgs.nixlore.dev>
In-Reply-To: <552442.patch.76ad086c1d73@nixpkgs.nixlore.dev>
References: <552442@nixpkgs.nixlore.dev> <552442.patch.76ad086c1d73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552442#discussion_r3801787227
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/plugin-submodule.nix b/pkgs/applications/editors/neovim/plugin-submodule.nix
> @@ -22,7 +22,7 @@ let
>        options = {
>          config = mkOption {
>            type = types.nullOr types.lines;
> -          description = "viml configuration associated with this plugin.";
> +          description = "Configuration associated with this plugin. The wrapper supports viml and lua according to `type`.";

Description was misleading so it's nice to change it. `type` can be an arbitrary string though so the description is still misleading. 
Also the description of `type` should also remain in `type`.
Maybe something like 
`Configuration can be  in any language (viml by default), see the "type" plugin option` ?
