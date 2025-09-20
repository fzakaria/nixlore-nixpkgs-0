From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-25.05] rcu: 4.0.26 -> 4.0.29
Date: Sat, 20 Sep 2025 16:36:40 +0000
Message-ID: <444667.c3315093064@nixpkgs.nixlore.dev>
In-Reply-To: <444667@nixpkgs.nixlore.dev>
References: <444667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444667#issuecomment-3315093064
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
       error: attribute 'opencv3' missing
       at /home/puna/.cache/nixpkgs-review/pr-444667-1/nixpkgs/pkgs/development/haskell-modules/hackage-packages.nix:488933:22:
        488932|     }
        488933|   ) { inherit (pkgs) opencv3; };
             |                      ^
        488934|
       Did you mean one of opencv, opencv4, opencbm, opencc or opencpn?
https://github.com/NixOS/nixpkgs/pull/444667 failed to build: Failed to list packages: nix-env failed with exit code 1
```

*agh, I guess the fix for that never got backported to stable*
