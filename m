From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.cma: 4.4.0 -> 4.4.1 ; python312Packages.pymoo: disable test that fails on Darwin due to numeric precision differences (python 3.12 only)
Date: Wed, 17 Dec 2025 00:29:59 +0000
Message-ID: <471495.rc2625188280@nixpkgs.nixlore.dev>
In-Reply-To: <471495.patch.a4b138f16002@nixpkgs.nixlore.dev>
References: <471495@nixpkgs.nixlore.dev> <471495.patch.a4b138f16002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471495#discussion_r2625188280
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cma/default.nix b/pkgs/development/python-modules/cma/default.nix

The hash should change too.

```suggestion
    hash = "sha256-06QPs2hbrIbrPRWidlZYf0jcMGdcDYfg89Ad+4IX/Co=";
```
