From: "ein-shved" <ein-shved@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.lsp-format-modifications-nvim: init at 2025-12-11
Date: Thu, 11 Dec 2025 17:17:38 +0000
Message-ID: <469822.rc2611416628@nixpkgs.nixlore.dev>
In-Reply-To: <469822.rc2609387426@nixpkgs.nixlore.dev>
References: <469822@nixpkgs.nixlore.dev> <469822.rc2609387426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469822#discussion_r2611416628
X-GitHub-Login: ein-shved
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pyroveil/package.nix b/pkgs/by-name/py/pyroveil/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  ];
> +
> +  init = ./init.sh;
> +
> +  postInstall = ''
> +    mkdir -p "$out/share/pyroveil"
> +    cp -r ../hacks "$out/share/pyroveil"
> +    install -D "$init" "$out/bin/pyroveil-init"

Sorry, added this by mistake
