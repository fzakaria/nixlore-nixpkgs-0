From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marktext: 0.17.0-unstable-2025-11-19 -> 0.19.1 (migrating from yarn to pnpm)
Date: Fri, 25 Sep 2026 13:21:57 +0000
Message-ID: <550608.rc4104907302@nixpkgs.nixlore.dev>
In-Reply-To: <550608.patch.c5494648d9a8@nixpkgs.nixlore.dev>
References: <550608@nixpkgs.nixlore.dev> <550608.patch.c5494648d9a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550608#discussion_r4104907302
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/marktext/package.nix b/pkgs/by-name/ma/marktext/package.nix
> @@ -2,180 +2,146 @@
> [...]
>    src = fetchFromGitHub {
>      owner = "marktext";
>      repo = "marktext";
> -    rev = "aa71e33e07845419533d767ad0d260a7c267cec7";
> -    hash = "sha256-c/MxYGFFCfC5KcvtBYuxSqeZ4WuAq5zPuBfYqXczicU=";
> -    postFetch = ''
> -      cd $out
> -      patch -p1 < ${./0001-update-electron.patch}

That file should be deleted, too
