From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: dprint
Date: Sun, 31 Aug 2025 03:03:36 +0000
Message-ID: <438758.c3239705957@nixpkgs.nixlore.dev>
In-Reply-To: <438758@nixpkgs.nixlore.dev>
References: <438758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438758#issuecomment-3239705957
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From your linked repository

https://github.com/nix-community/nixvim/blob/a7961731fc232e5c669b4a201cc4aaa0e9eaec82/flake.lock#L67-L82

```nix
    "nixpkgs": {
      "locked": {
        "lastModified": 1756536218,
        "narHash": "sha256-ynQxPVN2FIPheUgTFhv01gYLbaiSOS7NgWJPm9LF9D0=",
        "owner": "NixOS",
        "repo": "nixpkgs",
        "rev": "a918bb3594dd243c2f8534b3be01b3cb4ed35fd1",
        "type": "github"
      },
      "original": {
        "owner": "NixOS",
        "ref": "nixpkgs-unstable",
        "repo": "nixpkgs",
        "type": "github"
      }
    },
```

The nixpkgs-unstable revision refers

https://github.com/NixOS/nixpkgs/blob/a918bb3594dd243c2f8534b3be01b3cb4ed35fd1/pkgs/by-name/dp/dprint/package.nix

This rev does not include https://github.com/NixOS/nixpkgs/pull/436967
