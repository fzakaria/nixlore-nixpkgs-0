From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] papra: 26.4.0 -> 26.5.0
Date: Wed, 01 Jul 2026 23:39:42 +0000
Message-ID: <531079.rc3509619235@nixpkgs.nixlore.dev>
In-Reply-To: <531079.patch.288e0e173850@nixpkgs.nixlore.dev>
References: <531079@nixpkgs.nixlore.dev> <531079.patch.288e0e173850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531079#discussion_r3509619235
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/papra/package.nix b/pkgs/by-name/pa/papra/package.nix
> @@ -1,37 +1,41 @@
> [...]
>    nix-update-script,
> +  tsx,
>  }:
>  let
> -  pnpm = pnpm_10;
> +  pnpm = pnpm_11.override { nodejs-slim = nodejs-slim_26; };
> +  nodejs = nodejs_26;
> +  tsx' = tsx.override { nodejs-slim_22 = nodejs-slim_26; };

Can you rebase and update this?
```suggestion
  tsx' = tsx.override { nodejs-slim_24 = nodejs-slim_26; };
```
