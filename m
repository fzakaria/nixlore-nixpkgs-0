From: "Misaka13514" <Misaka13514@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipatool: fix build with proxyVendor
Date: Mon, 13 Jul 2026 12:25:23 +0000
Message-ID: <541418.c4957912192@nixpkgs.nixlore.dev>
In-Reply-To: <541418@nixpkgs.nixlore.dev>
References: <541418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541418#issuecomment-4957912192
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`71d8654`](https://github.com/Defelo/nixpkgs-review-gha/commit/71d865464aa149e8ac87cc23305ece0506089a89))

Command: `nixpkgs-review pr 541418`
Commit: [`e313f11c6495722fcdd82c2536d47f435c6a96a2`](https://github.com/NixOS/nixpkgs/commit/e313f11c6495722fcdd82c2536d47f435c6a96a2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e313f11c6495722fcdd82c2536d47f435c6a96a2..pull/541418/head))
Merge: [`4caf15a0ea70aeac4f121f4a4211e3f156f44f68`](https://github.com/NixOS/nixpkgs/commit/4caf15a0ea70aeac4f121f4a4211e3f156f44f68)

Logs: https://github.com/Misaka13514/nixpkgs-review-gha/actions/runs/29249415006/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/ycv0z3b2237n3hqiibl1kiinxm0yvphj-ipatool-2.3.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/78j6xgc8yys6mi504ja8rh0dvj029b20-ipatool-2.3.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/ilh0karl12disax0hxqwn0hkr84w2y07-ipatool-2.3.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ipatool

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ipatool

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- ipatool
