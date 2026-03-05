From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] piliplus: 1.1.6 -> 2.0.0.1
Date: Thu, 05 Mar 2026 09:11:47 +0000
Message-ID: <496810.c4003521469@nixpkgs.nixlore.dev>
In-Reply-To: <496810@nixpkgs.nixlore.dev>
References: <496810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496810#issuecomment-4003521469
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 496810`
Commit: [`aa51e8a64bf1c41bd270717e38f51027bf5a1447`](https://github.com/NixOS/nixpkgs/commit/aa51e8a64bf1c41bd270717e38f51027bf5a1447) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/aa51e8a64bf1c41bd270717e38f51027bf5a1447..pull/496810/head))
Merge: [`ca6eec94c0ac5a00cadd1d802f49a3d59c6d7c3a`](https://github.com/NixOS/nixpkgs/commit/ca6eec94c0ac5a00cadd1d802f49a3d59c6d7c3a)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/22710475464

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-496810-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/iwgrmj4b3dbnv7zh3hjc1nfczw6dl4qs-piliplus-2.0.0.1 \
  /nix/store/mk3m78n9y1bkqzjhp3z9f4p3x2ahzqdr-piliplus-2.0.0.1-debug \
  /nix/store/1zdzfzca6g3w1hja6cp9n999x6i1r7xb-piliplus-2.0.0.1-pubcache
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-496810-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/bs68vfmss6gb85k7a83z3pn3al8a48d1-piliplus-2.0.0.1 \
  /nix/store/fh0648afd54bxqisspc6v70zg4pyw73w-piliplus-2.0.0.1-debug \
  /nix/store/8zk765di9pi40mq7k7gv2z28gk7vk6lk-piliplus-2.0.0.1-pubcache
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- piliplus
- piliplus.debug
- piliplus.pubcache

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- piliplus
- piliplus.debug
- piliplus.pubcache
