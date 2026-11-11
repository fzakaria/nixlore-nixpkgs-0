From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] veusz: fix runtime
Date: Wed, 11 Nov 2026 19:40:17 +0000
Message-ID: <586342.rc4542470703@nixpkgs.nixlore.dev>
In-Reply-To: <586342.patch.fce58299082a@nixpkgs.nixlore.dev>
References: <586342@nixpkgs.nixlore.dev> <586342.patch.fce58299082a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586342#discussion_r4542470703
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/veusz/package.nix b/pkgs/by-name/ve/veusz/package.nix
> @@ -1,30 +1,40 @@
> [...]
>      qt6.qmake
>      qt6.wrapQtAppsHook
>    ];
>  
>    dontUseQmakeConfigure = true;
>  
> -  buildInputs = [ qt6.qtbase ];
> +  buildInputs = [

should we also add `qt6.qtwayland`?
