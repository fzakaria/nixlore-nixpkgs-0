From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] revive: 1.11.0 -> 1.12.0
Date: Tue, 23 Sep 2025 10:42:53 +0000
Message-ID: <437931.rc2371883588@nixpkgs.nixlore.dev>
In-Reply-To: <437931.patch.62c7d4866edb@nixpkgs.nixlore.dev>
References: <437931@nixpkgs.nixlore.dev> <437931.patch.62c7d4866edb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437931#discussion_r2371883588
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/revive/package.nix b/pkgs/by-name/re/revive/package.nix
> @@ -8,13 +8,13 @@
> [...]
> +  version = "1.12.0";
>  
>    src = fetchFromGitHub {
>      owner = "mgechev";
>      repo = "revive";
>      tag = "v${version}";
> -    hash = "sha256-89BlSc2tgxAJUGZM951fF+0H+SOsl0+xz/G18neRZxI=";
> +    hash = "sha256-tgHBDuzkBEt5EP3iiNHXHAQZu0jN/eKk/gW04uswL/U=";

Hash mismatch on darwin:

```
error: hash mismatch in fixed-output derivation '/nix/store/13j3dvp0q9ckbk6x06z3hmyq9ykkp9gx-source.drv':
         specified: sha256-tgHBDuzkBEt5EP3iiNHXHAQZu0jN/eKk/gW04uswL/U=
            got:    sha256-LP9jH/hQPeqoUiZgj3nUtoe5mOCXFbZ+6Dokbw8tRjo=
```
