From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nginxModules.acme: init at 0.4.1
Date: Mon, 10 Nov 2025 18:27:53 +0000
Message-ID: <433676.rc2511555153@nixpkgs.nixlore.dev>
In-Reply-To: <433676.patch.c72d5cf5f1e1@nixpkgs.nixlore.dev>
References: <433676@nixpkgs.nixlore.dev> <433676.patch.c72d5cf5f1e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433676#discussion_r2511555153
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nginx-acme.nix b/nixos/tests/nginx-acme.nix
> @@ -0,0 +1,120 @@
> [...]
> +            location / {
> +              return 404;
> +            }
> +          }
> +        '';
> +        virtualHosts."${fqdn}" =
> +          let
> +            testroot = pkgs.runCommand "testroot" { } ''

Why not use writeText?
