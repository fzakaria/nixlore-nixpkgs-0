From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starpls: 0.1.21 -> 0.1.22-unstable-2025-12-30
Date: Tue, 12 Aug 2025 13:11:43 +0000
Message-ID: <432618.rc2269801521@nixpkgs.nixlore.dev>
In-Reply-To: <432618.patch.c9970bdb9274@nixpkgs.nixlore.dev>
References: <432618@nixpkgs.nixlore.dev> <432618.patch.c9970bdb9274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432618#discussion_r2269801521
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/starpls/package.nix b/pkgs/by-name/st/starpls/package.nix
> @@ -5,19 +5,22 @@
> [...]
>    src = fetchFromGitHub {
>      owner = "withered-magic";
>      repo = "starpls";
> -    # https://github.com/withered-magic/starpls/commit/96ef5d0548748745756c421960e0ebb5cfbef963
> -    rev = "96ef5d0548748745756c421960e0ebb5cfbef963";
> -    hash = "sha256-PymdSITGeSxKwcLnsJPKc73E8VDS8SSRBRRNQSKvnbU=";
> +    # https://github.com/withered-magic/starpls/commit/db21acd3cb24893315dd601484c7d40689589e9a
> +    rev = commit;

```suggestion
    rev = "db21acd3cb24893315dd601484c7d40689589e9a";
```
