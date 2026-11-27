From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginxModules.moreheaders: 0.41 -> 0.42
Date: Fri, 27 Nov 2026 22:46:23 +0000
Message-ID: <594313.c7229605473@nixpkgs.nixlore.dev>
In-Reply-To: <594313@nixpkgs.nixlore.dev>
References: <594313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594313#issuecomment-7229605473
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594313`
Commit: [`186be45b4d4c2638db9bc1d8df1d097e8889f30a`](https://github.com/NixOS/nixpkgs/commit/186be45b4d4c2638db9bc1d8df1d097e8889f30a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/186be45b4d4c2638db9bc1d8df1d097e8889f30a..pull/594313/head))
Merge: [`e04793f5fd6b024fa29456a09930a7711f980159`](https://github.com/NixOS/nixpkgs/commit/e04793f5fd6b024fa29456a09930a7711f980159)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46076293751/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/h4806pmji14s96aij48d9llw4y7fvq58-angie-1.12.5 \
  /nix/store/k3i8mcf452aigs49siawjbr35zam6ms1-nginx-1.30.8-doc \
  /nix/store/ch231m7g8v4hlj8drnc89k96qk4anfvd-nginx-1.31.10-doc \
  /nix/store/rs9cxpl4yd1cc26iz6gjnl3hizfn1cc0-nginx-1.31.10 \
  /nix/store/9dk7bgys2z82bdrrp4h2zf91kb2ayj12-angie-1.12.5-doc \
  /nix/store/c0awg61j95b2dxd5nsj3p5f4fhgzl9dl-vm-test-run-testers-lychee-link-check-run \
  /nix/store/n7z3kgh0k4nhbqfyp43hpw5wwsrb6q3v-nginx-1.30.8
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/79ydghjzj049991vsqm3gllqm1yi03ln-python3.14-devpi-ldap-2.1.1-unstable-2026-01-22-dist \
  /nix/store/112c9rqr0ahm9ppg9vj55c18nh12m8lg-python3.14-devpi-server-6.20.3-dist \
  /nix/store/rwxrnbm4hj2x5wpxm3019z32qczr3h08-python3.13-devpi-ldap-2.1.1-unstable-2026-01-22 \
  /nix/store/7mlzg8ib3i7xbg5czp88l74b37kr1a0w-angie-1.12.5-doc \
  /nix/store/6jb4dmndhqh0lim2dschkdwh35v2zgbl-devpi-client-7.2.1 \
  /nix/store/ipvva55mx5il9d0838g5kbq7vn4vwymd-nginx-1.31.10 \
  /nix/store/b240n4s6zphmvncp9b2b5qncvjmi84i1-angie-1.12.5 \
  /nix/store/j179agnd73g0wswxza24jzy2dxav39d0-python3.14-devpi-ldap-2.1.1-unstable-2026-01-22 \
  /nix/store/6aihi2bipz9hrdpbl1fbkphdlpprxdhx-nginx-1.31.10-doc \
  /nix/store/hdj5rpwq4hknrj6bmqwl6zvyqrk2pg66-nginx-1.30.8 \
  /nix/store/d7dsn7mmnjx8340hqw62dv5f5wxf5r9s-nginx-1.30.8-doc \
  /nix/store/hhanr20h8lq0i696pkh2s3m5xqs4qp41-devpi-6.20.3 \
  /nix/store/mdsrhhx214zl5is0xhm6zicfp5ycl3b0-devpi-client-7.2.1-dist \
  /nix/store/qzxpzcx4qpl212d8zja7cqd9liiwddi1-python3.13-devpi-server-6.20.3 \
  /nix/store/zj304i4pdq73hxm1fq37m8x3vdrybp30-python3.14-devpi-server-6.20.3 \
  /nix/store/zy2m6j70aihva2lbrss15cr21w7yc9x5-python3.13-devpi-ldap-2.1.1-unstable-2026-01-22-dist \
  /nix/store/kswm26m5rc4whl5racncirp71gagbr62-python3.13-devpi-server-6.20.3-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qijdp1rqnklb14w7kidzpxdpzvkzg0gs-angie-1.12.5-doc \
  /nix/store/9dhyryvcdishysx3zyssimvz76l0l1hq-nginx-1.30.8-doc \
  /nix/store/4421ywc0f75b4c0av34il69dmxcyh60j-python3.14-devpi-ldap-2.1.1-unstable-2026-01-22 \
  /nix/store/8h1js9rzkzmbbpc1rpishb47lx55qxxn-python3.14-devpi-server-6.20.3-dist \
  /nix/store/f2db7w1vc655xdsj1q2x0l59z7cphk5n-nginx-1.30.8 \
  /nix/store/blh4zxjpynj1mczw4fcazv1dx67wipa1-devpi-client-7.2.1 \
  /nix/store/ns9driqdlvyrv3v3w8xg8lbz86i6vaqr-nginx-1.31.10 \
  /nix/store/dbzp3q2fid6n0zn7qn6zakmq52arn499-nginx-1.31.10-doc \
  /nix/store/v955qp65liqggca9irmi1w1nhnxhlc1s-python3.14-devpi-server-6.20.3 \
  /nix/store/g47k99m3aj0hkzc5ml31gl0s2d6hv4i3-devpi-6.20.3 \
  /nix/store/ak6mahbakwfc8m43z7rl0cwvfm9g8x0p-python3.14-devpi-ldap-2.1.1-unstable-2026-01-22-dist \
  /nix/store/bq7dv2hnx1x2ks4y2drasybinajm54fs-devpi-client-7.2.1-dist \
  /nix/store/8b1ji5xxdg3453ycw3h9vzb0q6zwzdx7-angie-1.12.5
```
---
### `x86_64-linux`

  :x: 8 packages failed to build:

- devpi-server
- python313Packages.devpi-ldap
- python313Packages.devpi-web
- python313Packages.devpi-server
- python314Packages.devpi-server
- python314Packages.devpi-ldap
- python314Packages.devpi-web
- devpi-client

  :white_check_mark: 4 packages built:

- angie
- nginx (nginxStable)
- nginxMainline
- tests.testers.lycheeLinkCheck.network

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python313Packages.devpi-web
- python314Packages.devpi-web

  :white_check_mark: 9 packages built:

- angie
- nginx (nginxStable)
- nginxMainline
- python313Packages.devpi-ldap
- python313Packages.devpi-server
- devpi-server
- python314Packages.devpi-server
- python314Packages.devpi-ldap
- devpi-client

  :grey_question: 1 package not supported on this runner:

- tests.testers.lycheeLinkCheck.network

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python313Packages.devpi-ldap
- python313Packages.devpi-server
- python313Packages.devpi-web
- python314Packages.devpi-web

  :white_check_mark: 7 packages built:

- angie
- devpi-client
- devpi-server
- nginx (nginxStable)
- nginxMainline
- python314Packages.devpi-ldap
- python314Packages.devpi-server
