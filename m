From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lifeograph: 3.0.4 -> 3.1.4
Date: Sun, 09 Aug 2026 21:01:57 +0000
Message-ID: <546684.rc3745256449@nixpkgs.nixlore.dev>
In-Reply-To: <546684.rc3745238775@nixpkgs.nixlore.dev>
References: <546684@nixpkgs.nixlore.dev> <546684.rc3745238775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546684#discussion_r3745256449
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lifeograph/package.nix b/pkgs/by-name/li/lifeograph/package.nix
> @@ -1,47 +1,51 @@
> [...]
>      gtkmm4
> -    libchamplain_libsoup3
>      libshumate
> +    python3
>    ];
>  
> -  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
> +  passthru.updateScript = nix-update-script { };

Why is this needed? I didn't find anything unusual at https://gitlab.com/bilheps/lifeograph/-/tags.
