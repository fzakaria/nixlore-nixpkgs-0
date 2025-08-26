From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] lxde: various updates / cleanup
Date: Tue, 26 Aug 2025 21:17:36 +0000
Message-ID: <436105.rc2302164675@nixpkgs.nixlore.dev>
In-Reply-To: <436105.patch.3c2a77a54aa8@nixpkgs.nixlore.dev>
References: <436105@nixpkgs.nixlore.dev> <436105.patch.3c2a77a54aa8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436105#discussion_r2302164675
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lxde/core/lxappearance/default.nix b/pkgs/desktops/lxde/core/lxappearance/default.nix
> @@ -35,6 +45,8 @@ stdenv.mkDerivation rec {
>      ./lxappearance-0.6.3-xdg.system.data.dirs.patch
>    ];
>  
> +  env.XSLTPROC = lib.getExe' (lib.getBin libxslt) "xsltproc";

`getExe'` should already `getBin`?
