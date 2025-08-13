From: "soyouzpanda" <soyouzpanda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lasuite-docs: fix mail notifications
Date: Wed, 13 Aug 2025 20:05:12 +0000
Message-ID: <432753.rc2274508993@nixpkgs.nixlore.dev>
In-Reply-To: <432753.r3117506804@nixpkgs.nixlore.dev>
References: <432753@nixpkgs.nixlore.dev> <432753.r3117506804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432753#discussion_r2274508993
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mj/mjml-cli/package.nix b/pkgs/by-name/mj/mjml-cli/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +    #yarnBuildHook
> +    nodejs
> +  ];
> +
> +  buildPhase = ''
> +    yarn workspace mjml-cli build
> +  '';
> +})

There is no `meta` section. (see https://github.com/NixOS/nixpkgs/blob/master/doc/stdenv/meta.chapter.md)
