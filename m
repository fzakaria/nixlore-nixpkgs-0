From: "chillcicada" <chillcicada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] magi: init at 0.9.0
Date: Thu, 26 Mar 2026 01:38:41 +0000
Message-ID: <496017.rc2991987681@nixpkgs.nixlore.dev>
In-Reply-To: <496017.patch.22edb159e7ac@nixpkgs.nixlore.dev>
References: <496017@nixpkgs.nixlore.dev> <496017.patch.22edb159e7ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496017#discussion_r2991987681
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/magi/package.nix b/pkgs/by-name/ma/magi/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  rustPlatform,
> +  fetchFromGitHub,
> +  pkg-config,
> +  libgit2,
> +  openssl,
> +  lib,
> +  zlib,
> +  git,

```suggestion
  gitMinimal,
```

use `gitMinimal` instead
