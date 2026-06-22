From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.beets: 2.11.0 -> 2.12.0
Date: Mon, 22 Jun 2026 16:35:37 +0000
Message-ID: <534285.rc3453907465@nixpkgs.nixlore.dev>
In-Reply-To: <534285.patch.9247d13ebfb1@nixpkgs.nixlore.dev>
References: <534285@nixpkgs.nixlore.dev> <534285.patch.9247d13ebfb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534285#discussion_r3453907465
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beets-alternatives/default.nix b/pkgs/development/python-modules/beets-alternatives/default.nix
> @@ -38,6 +38,10 @@ buildPythonPackage rec {
>        url = "https://github.com/geigerzaehler/beets-alternatives/commit/84fdb0fa15225cce1e881b07bddcb52715677915.patch";
>        hash = "sha256-rURvP7aNJ+I9bPjk43t8rYujOK1iUS1J4RFMAHfa5AU=";
>      })
> +    (fetchpatch {

```suggestion
    # Fix for Beets 2.12; see https://github.com/geigerzaehler/beets-alternatives/pull/234
    (fetchpatch {
```
