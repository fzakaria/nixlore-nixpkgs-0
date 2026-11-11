From: "janvhs" <janvhs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mg-troglobit: init at 4.6
Date: Wed, 11 Nov 2026 20:17:12 +0000
Message-ID: <582150.rc4542830216@nixpkgs.nixlore.dev>
In-Reply-To: <582150.patch.31cc931e8b6f@nixpkgs.nixlore.dev>
References: <582150@nixpkgs.nixlore.dev> <582150.patch.31cc931e8b6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582150#discussion_r4542830216
X-GitHub-Login: janvhs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mg/mg-troglobit/package.nix b/pkgs/by-name/mg/mg-troglobit/package.nix
> @@ -0,0 +1,36 @@
> +{
> +  autoreconfHook,
> +  fetchFromGitHub,
> +  lib,
> +  nix-update-script,
> +  stdenv,
> +}:

```suggestion
{
  autoreconfHook,
  coreutils,
  diffutils,
  fetchFromGitHub,
  gzip,
  lib,
  makeWrapper,
  ncurses,
  nix-update-script,
  stdenv,
}:
```

(see comments below)
