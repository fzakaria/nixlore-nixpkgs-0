From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim: set provider configuration to initrc
Date: Wed, 11 Feb 2026 19:51:14 +0000
Message-ID: <487390.rc2795186500@nixpkgs.nixlore.dev>
In-Reply-To: <487390.rc2790594194@nixpkgs.nixlore.dev>
References: <487390@nixpkgs.nixlore.dev> <487390.rc2790594194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487390#discussion_r2795186500
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/wrapper.nix b/pkgs/applications/editors/neovim/wrapper.nix
> @@ -125,12 +126,7 @@ let
>  
>          wrapperArgsStr = if lib.isString wrapperArgs then wrapperArgs else lib.escapeShellArgs wrapperArgs;
>  
> -        generatedWrapperArgs = [
> -          # vim accepts a limited number of commands so we join all the provider ones
> -          "--add-flags"
> -          ''--cmd "lua ${providerLuaRc}"''
> -        ]

Maybe i'm being overly cautious @mrcjkb any thoughts?
