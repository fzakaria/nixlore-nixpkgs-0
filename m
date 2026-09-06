From: "flippette" <flippette@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bs-manager: 1.5.6 -> 1.6.0
Date: Sun, 06 Sep 2026 14:55:51 +0000
Message-ID: <556190.c5560050208@nixpkgs.nixlore.dev>
In-Reply-To: <556190@nixpkgs.nixlore.dev>
References: <556190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556190#issuecomment-5560050208
X-GitHub-Login: flippette
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

building this package fails for me from a hash mismatch on `nixos-unstable-small` since this patch:

```
error: hash mismatch in fixed-output derivation '/nix/store/1r9w9yw51nw1mk6arylrcl2b9j5fgyi5-bs-manager-1.6.0-extra-npm-deps.drv':
           likely URL: (unknown)
            specified: sha256-jw7vhYF3//GWIpjlvK+iJakzy2c84Xyx0e6XsBJjAlg=
                  got: sha256-jE/M22QQzuTS0zgcB+tLEL8Ey61HE8MP7H1MTX060gY=
        expected path: /nix/store/7vrg1jn0cjfv0z4lhlji01x9b3c5p58b-bs-manager-1.6.0-extra-npm-deps
             got path: /nix/store/63lkpr255zx68hb8wm9iqjriw81hpaqc-bs-manager-1.6.0-extra-npm-deps
```
