From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovimUtils.makeVimPackageInfo: to help deal with plugin dependencies
Date: Tue, 30 Dec 2025 23:29:50 +0000
Message-ID: <474920.rc2654304775@nixpkgs.nixlore.dev>
In-Reply-To: <474920.patch.84c982d44783@nixpkgs.nixlore.dev>
References: <474920@nixpkgs.nixlore.dev> <474920.patch.84c982d44783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474920#discussion_r2654304775
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/utils.nix b/pkgs/applications/editors/neovim/utils.nix
> @@ -59,6 +59,70 @@ let
>        opt = map (x: x.plugin) pluginsPartitioned.right;
>      };
>  
> +  /**
> +    * Builds a vim package (see ':h packages') with additionnal info:
> +    - the user lua configuration (specified by user)
> +    - the advised and advised by nixpkgs in passthru.initLua)

Unclear you are talking about a lua config here.
