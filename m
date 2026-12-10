From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yaziPlugins.restore: remove as deprecated
Date: Thu, 10 Dec 2026 07:53:20 +0000
Message-ID: <600115.rc4869138891@nixpkgs.nixlore.dev>
In-Reply-To: <600115.patch.005dd31da04c@nixpkgs.nixlore.dev>
References: <600115@nixpkgs.nixlore.dev> <600115.patch.005dd31da04c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600115#discussion_r4869138891
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yazi/plugins/default.nix b/pkgs/by-name/ya/yazi/plugins/default.nix
> @@ -72,12 +75,22 @@ let
> [...]
> +  (extends plugins)
> +  (extends aliases)
> +  (extends (_: _: { inherit mkYaziPlugin; }))
> +  lib.makeExtensible
>  ]
> -// {
> -  inherit mkYaziPlugin;
> -}

How is this related to the package removal?

Maybe I am missing something... (sorry, didn't have enough coffee this morning)
