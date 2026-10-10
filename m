From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchPnpmDeps: add fetcherVersion 5
Date: Sat, 10 Oct 2026 19:46:10 +0000
Message-ID: <565315.rc4238971845@nixpkgs.nixlore.dev>
In-Reply-To: <565315.patch.6692f1219c57@nixpkgs.nixlore.dev>
References: <565315@nixpkgs.nixlore.dev> <565315.patch.6692f1219c57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565315#discussion_r4238971845
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-pnpm-deps/default.nix b/pkgs/build-support/node/fetch-pnpm-deps/default.nix
> @@ -19,6 +19,7 @@ let
>    supportedFetcherVersions = [
>      3 # Build a reproducible tarball. See https://github.com/NixOS/nixpkgs/pull/469950
>      4 # Dump SQLite database to an SQL file. See https://github.com/NixOS/nixpkgs/pull/522703
> +    5 # Keep virtual store materializations out of the archived store.

```suggestion
    5 # Keep virtual store materializations out of the archived store. See https://github.com/NixOS/nixpkgs/pull/565315
```
