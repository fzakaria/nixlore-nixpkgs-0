From: "fleaz" <fleaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] frigate: 0.15.2 -> 0.16.0
Date: Thu, 21 Aug 2025 19:00:27 +0000
Message-ID: <434881.rc2291897734@nixpkgs.nixlore.dev>
In-Reply-To: <434881.patch.932a20ef923f@nixpkgs.nixlore.dev>
References: <434881@nixpkgs.nixlore.dev> <434881.patch.932a20ef923f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434881#discussion_r2291897734
X-GitHub-Login: fleaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/frigate.nix b/nixos/modules/services/video/frigate.nix
> @@ -549,6 +560,23 @@ in
> [...]
> +            root = cfg.package.web;
> +            extraConfig = ''
> +              access_log off;
> +              add_header Cache-Control "public";
> +            '';
> +          };
> +          "~ ^/.*-([A-Za-z0-9]+)\.webmanifest$" = {
> +            root = cfg.packag.web;

typo
