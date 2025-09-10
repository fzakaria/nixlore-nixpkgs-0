From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postcss-cli: init at 11.0.1
Date: Wed, 10 Sep 2025 12:34:22 +0000
Message-ID: <440967.rc2336614647@nixpkgs.nixlore.dev>
In-Reply-To: <440967@nixpkgs.nixlore.dev>
References: <440967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440967#discussion_r2336614647
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/aliases.nix b/pkgs/development/node-packages/aliases.nix
> @@ -173,7 +173,6 @@ mapAliases {
>    pkg = pkgs.vercel-pkg; # added 2023-10-04
>    inherit (pkgs) pm2; # added 2024-01-22
>    inherit (pkgs) pnpm; # added 2024-06-26
> -  postcss-cli = throw "postcss-cli has been removed because it was broken"; # added 2025-03-24
>    inherit (pkgs) prettier; # added 2025-05-31

```suggestion
  inherit (pkgs) postcss-cli; # added 2025-09-10
  inherit (pkgs) prettier; # added 2025-05-31
```
