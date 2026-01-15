From: "kurogeek" <kurogeek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Inventree: init pkgs, modules
Date: Thu, 15 Jan 2026 08:05:04 +0000
Message-ID: <478011.rc2693359022@nixpkgs.nixlore.dev>
In-Reply-To: <478011.rc2676229801@nixpkgs.nixlore.dev>
References: <478011@nixpkgs.nixlore.dev> <478011.rc2676229801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478011#discussion_r2693359022
X-GitHub-Login: kurogeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inventree/package.nix b/pkgs/by-name/in/inventree/package.nix
> @@ -0,0 +1,235 @@
> [...]
> +        export PATH=$PATH:$TMP/frontend/node_modules/.bin
> +        substituteInPlace $TMP/frontend/vite.config.ts --replace-warn "../../src/backend/InvenTree/web/static/web" "$out/static/web"
> +
> +        npm run build
> +      '';
> +    });
> +in
> +with python3.pkgs;

Done
