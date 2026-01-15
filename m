From: "kurogeek" <kurogeek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Inventree: init pkgs, modules
Date: Thu, 15 Jan 2026 08:05:52 +0000
Message-ID: <478011.rc2693361176@nixpkgs.nixlore.dev>
In-Reply-To: <478011.rc2676244942@nixpkgs.nixlore.dev>
References: <478011@nixpkgs.nixlore.dev> <478011.rc2676244942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478011#discussion_r2693361176
X-GitHub-Login: kurogeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inventree/package.nix b/pkgs/by-name/in/inventree/package.nix
> @@ -0,0 +1,235 @@
> [...]
> +  ++ django-allauth.optional-dependencies.openid
> +  ++ django-allauth.optional-dependencies.mfa;
> +
> +  build-system = [ setuptools ];
> +  buildInputs = [ pkgs.breakpointHook ];
> +  nativeBuildInputs = [ pkgs.vim ];
> +
> +  patches = [ ./skip-checks.patch ];

Done
