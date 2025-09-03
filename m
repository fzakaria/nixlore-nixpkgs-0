From: "wrvsrx" <wrvsrx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] open-webui: fix build
Date: Wed, 03 Sep 2025 12:28:30 +0000
Message-ID: <438551.rc2318815218@nixpkgs.nixlore.dev>
In-Reply-To: <438551.rc2318581741@nixpkgs.nixlore.dev>
References: <438551@nixpkgs.nixlore.dev> <438551.rc2318581741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438551#discussion_r2318815218
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rapidocr/default.nix b/pkgs/development/python-modules/rapidocr/default.nix
> @@ -0,0 +1,124 @@
> [...]
> +  ];
> +
> +  postPatch = ''
> +    mkdir -p rapidocr/models
> +
> +    ln -s ${models}/* rapidocr/models
> +
> +    # Magic patch from upstream - what does this even do??

Done.
