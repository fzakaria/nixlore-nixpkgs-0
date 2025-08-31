From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] vimPlugins: strictly enforce only overrides in `overrides.nix`
Date: Sun, 31 Aug 2025 14:38:07 +0000
Message-ID: <438906.rc2312495610@nixpkgs.nixlore.dev>
In-Reply-To: <438906.patch.5baa7407987a@nixpkgs.nixlore.dev>
References: <438906@nixpkgs.nixlore.dev> <438906.patch.5baa7407987a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438906#discussion_r2312495610
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -3252,10 +3213,6 @@ in
>      }
>    );
>  
> -  ssr = super.ssr-nvim.overrideAttrs {

Believe this should be re-added and just fix the package name. Probably need to add an alias, in case someone has been relying on this bug.
