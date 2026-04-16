From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.neorg: enable tests
Date: Thu, 16 Apr 2026 17:04:37 +0000
Message-ID: <495851.rc3094974258@nixpkgs.nixlore.dev>
In-Reply-To: <495851.rc3082521904@nixpkgs.nixlore.dev>
References: <495851@nixpkgs.nixlore.dev> <495851.rc3082521904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495851#discussion_r3094974258
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
> @@ -885,6 +885,14 @@ in
>    });
>  
>    neorg = prev.neorg.overrideAttrs {
> +
> +    doCheck = true;

tests were not enabled in previous PR.
