From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchPnpmDeps: fix reproducibility of pnpm v11 store index
Date: Thu, 21 May 2026 17:08:25 +0000
Message-ID: <522703.rc3282996006@nixpkgs.nixlore.dev>
In-Reply-To: <522703.patch.f2ba699f37b4@nixpkgs.nixlore.dev>
References: <522703@nixpkgs.nixlore.dev> <522703.patch.f2ba699f37b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522703#discussion_r3282996006
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-pnpm-deps/default.nix b/pkgs/build-support/node/fetch-pnpm-deps/default.nix
> @@ -19,6 +20,7 @@ let
>      1 # First version. Here to preserve backwards compatibility
>      2 # Ensure consistent permissions. See https://github.com/NixOS/nixpkgs/pull/422975
>      3 # Build a reproducible tarball. See https://github.com/NixOS/nixpkgs/pull/469950
> +    4 # Dump sqlite database to an sql file. See https://github.com/NixOS/nixpkgs/pull/522703

```suggestion
    4 # Dump SQLite database to an SQL file. See https://github.com/NixOS/nixpkgs/pull/522703
```
