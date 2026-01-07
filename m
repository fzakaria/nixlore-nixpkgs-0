From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] vimPlugins: update on 2026-01-07
Date: Wed, 07 Jan 2026 17:38:50 +0000
Message-ID: <477806.rc2669448978@nixpkgs.nixlore.dev>
In-Reply-To: <477806.patch.68db8f55ec01@nixpkgs.nixlore.dev>
References: <477806@nixpkgs.nixlore.dev> <477806.patch.68db8f55ec01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477806#discussion_r2669448978
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -1399,6 +1400,20 @@ assertNoAdditions {
> [...]
> +    '';
> +    nvimSkipModules = [
> +      # NOTE: `.init` fails to find `init.lua`
> +      # We can require the `init.lua` fine though
> +      "fzy.fzy-lua-native"
> +    ];
> +  };
> +

going to pull these changes out so it doesn't hold up the batch update
