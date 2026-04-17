From: "SchweGELBin" <SchweGELBin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mautrix-telegram: migrate to Go-based bridgev2 bridge
Date: Fri, 17 Apr 2026 11:57:27 +0000
Message-ID: <510662.rc3100057106@nixpkgs.nixlore.dev>
In-Reply-To: <510662@nixpkgs.nixlore.dev>
References: <510662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510662#discussion_r3100057106
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mautrix-telegram/package.nix b/pkgs/by-name/ma/mautrix-telegram/package.nix
> @@ -1,93 +1,43 @@
> [...]
> +  stdenv,
> +  buildGoModule,
>    fetchFromGitHub,
> -  python3,
> -
> -  withE2BE ? true,
> +  olm,
> +  withGoOlm ? false,

And it would be great to have consistent attributes to the mautrix packages:

```suggestion
  withGoolm ? false,
```
