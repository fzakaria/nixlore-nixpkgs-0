From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luaPackages.yalms: init at 0.0.2
Date: Wed, 22 Apr 2026 18:46:05 +0000
Message-ID: <512253.rc3126200881@nixpkgs.nixlore.dev>
In-Reply-To: <512253.rc3123119287@nixpkgs.nixlore.dev>
References: <512253@nixpkgs.nixlore.dev> <512253.rc3123119287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512253#discussion_r3126200881
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
> @@ -1838,3 +1838,4 @@ https://github.com/zk-org/zk-nvim/,,
>  https://github.com/troydm/zoomwintab.vim/,,
>  https://github.com/jalvesaq/zotcite/,,
>  https://github.com/nanotee/zoxide.vim/,,
> +https://github.com/ar-at-localhost/yalms/,,

You've already added the package into `luaPackages`, so adding it to vim plugins won't produce a failure
