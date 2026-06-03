From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm: switch to nodejs-slim
Date: Wed, 03 Jun 2026 09:16:26 +0000
Message-ID: <514575.rc3347285383@nixpkgs.nixlore.dev>
In-Reply-To: <514575.patch.36b6c90e6b2a@nixpkgs.nixlore.dev>
References: <514575@nixpkgs.nixlore.dev> <514575.patch.36b6c90e6b2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514575#discussion_r3347285383
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zi/zipline/package.nix b/pkgs/by-name/zi/zipline/package.nix
> @@ -31,7 +31,7 @@ let
>      PRISMA_FMT_BINARY = lib.getExe' prisma-engines_6 "prisma-fmt";
>    };
>  
> -  pnpm' = pnpm_10.override { nodejs = nodejs_24; };
> +  pnpm' = pnpm_10.override { nodejs-slim = nodejs_24; };

You added a `withNPM` argument for `pnpm`, we should either use that here or remove that argument.
