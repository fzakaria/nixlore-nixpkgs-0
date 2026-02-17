From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gimp3Plugins.gimp-xsanecli: init at d4fa7e8afc
Date: Tue, 17 Feb 2026 20:40:13 +0000
Message-ID: <433427.rc2818981298@nixpkgs.nixlore.dev>
In-Reply-To: <433427.patch.50295446619f@nixpkgs.nixlore.dev>
References: <433427@nixpkgs.nixlore.dev> <433427.patch.50295446619f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433427#discussion_r2818981298
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/gimp/plugins/default.nix b/pkgs/applications/graphics/gimp/plugins/default.nix
> @@ -215,6 +215,28 @@ lib.makeScope pkgs.newScope (
>        };
>      };
>  
> +    gimp-xsanecli = pluginDerivation rec {
> +      pname = "gimp-xsanecli";
> +      version = "d4fa7e8afc";
> +
> +      src = builtins.fetchTarball {

This is a gitea instance, it should be possible to use `fetchFromGitea` to fetch source.
