From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dissect-btrfs: 1.9 -> 1.10
Date: Sat, 11 Jul 2026 02:55:50 +0000
Message-ID: <495104.rc3562986313@nixpkgs.nixlore.dev>
In-Reply-To: <495104.patch.c920f32ddf0c@nixpkgs.nixlore.dev>
References: <495104@nixpkgs.nixlore.dev> <495104.patch.c920f32ddf0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495104#discussion_r3562986313
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dissect-btrfs/default.nix b/pkgs/development/python-modules/dissect-btrfs/default.nix

```suggestion
    full = lib.optionals (pythonOlder "3.14") [
      backports-zstd
    ];
```
