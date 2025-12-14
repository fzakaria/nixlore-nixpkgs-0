From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] istat-menus: 7.10.4 -> 7.20
Date: Sun, 14 Dec 2025 04:05:02 +0000
Message-ID: <470611.c3650173945@nixpkgs.nixlore.dev>
In-Reply-To: <470611@nixpkgs.nixlore.dev>
References: <470611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470611#issuecomment-3650173945
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The outputs on unstable and this are hash-identical, so additional testing for 25.11 is not needed.

No apparent breaking changes from the changelog.

```
% gh co 465229 && NIXPKGS_ALLOW_UNFREE=1 nix-build -A istat-menus
/nix/store/2aqviq57r21mczp8qj8lcd7h824xh1mr-istat-menus-7.20
% gh co 465229 && NIXPKGS_ALLOW_UNFREE=1 nix-build -A istat-menus --option system x86_64-darwin
/nix/store/k6w96j3gncf6k074yf6dacmr4s97wpbg-istat-menus-7.20
% gh co 470611 && NIXPKGS_ALLOW_UNFREE=1 nix-build -A istat-menus
/nix/store/2aqviq57r21mczp8qj8lcd7h824xh1mr-istat-menus-7.20
% gh co 470611 && NIXPKGS_ALLOW_UNFREE=1 nix-build -A istat-menus --option system x86_64-darwin
/nix/store/k6w96j3gncf6k074yf6dacmr4s97wpbg-istat-menus-7.20
```
