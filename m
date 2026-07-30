From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages: various fixes
Date: Thu, 30 Jul 2026 02:45:27 +0000
Message-ID: <545322.rc3679545581@nixpkgs.nixlore.dev>
In-Reply-To: <545322.patch.e5a89c72bae6@nixpkgs.nixlore.dev>
References: <545322@nixpkgs.nixlore.dev> <545322.patch.e5a89c72bae6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545322#discussion_r3679545581
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/anndata/default.nix b/pkgs/development/python-modules/anndata/default.nix
> @@ -1,52 +1,64 @@
> [...]
>    build-system = [
>      hatch-vcs
>      hatchling
>    ];
>  
> +  pythonRelaxDeps = [
> +    # "typing-extensions"
> +  ];

remove
