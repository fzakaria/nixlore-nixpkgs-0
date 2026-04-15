From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: update on 2026-04-15
Date: Wed, 15 Apr 2026 17:34:15 +0000
Message-ID: <510357.rc3088268096@nixpkgs.nixlore.dev>
In-Reply-To: <510357.patch.e6c4cf710334@nixpkgs.nixlore.dev>
References: <510357@nixpkgs.nixlore.dev> <510357.patch.e6c4cf710334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510357#discussion_r3088268096
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
> @@ -1612,18 +1612,18 @@ final: prev: {
> [...]
> +    meta.homepage = "https://github.com/z4p5a9/blamer.nvim/";
>      meta.hydraPlatforms = [ ];
>    };
>  
>    blink-cmp-avante = buildVimPlugin {
>      pname = "blink-cmp-avante";
> -    version = "0.1.0-unstable-2025-07-24";
> +    version = "0-unstable-2025-07-24";

revert
