From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.types-mysqlclient: 2.3.0.20260923 -> 2.3.0.20261122
Date: Tue, 24 Nov 2026 06:07:15 +0000
Message-ID: <592188.c7123604789@nixpkgs.nixlore.dev>
In-Reply-To: <592188@nixpkgs.nixlore.dev>
References: <592188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592188#issuecomment-7123604789
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592188`
Commit: [`acc19b30719c8a2ef29e11626ce2488578a282eb`](https://github.com/NixOS/nixpkgs/commit/acc19b30719c8a2ef29e11626ce2488578a282eb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/acc19b30719c8a2ef29e11626ce2488578a282eb..pull/592188/head))
Merge: [`77ef6bd6a84c7920771b00084f29441a3963e5c0`](https://github.com/NixOS/nixpkgs/commit/77ef6bd6a84c7920771b00084f29441a3963e5c0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45337028473/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vk372z7mfhlilc5h2538qz4ghhjbfvmq-python3.13-types-mysqlclient-2.3.0.20261122 \
  /nix/store/k7ncw7kc8b415ywipaymig5rv0f7268z-python3.14-types-mysqlclient-2.3.0.20261122-dist \
  /nix/store/6w8zgz1pzmj9ghb0rcz97kblkllb02am-python3.14-types-mysqlclient-2.3.0.20261122 \
  /nix/store/dv7j7acpmnbr33v71773av2b66gi1jaa-python3.13-types-mysqlclient-2.3.0.20261122-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vd7lkrlvibpb6kv2xyqhkbb3zdicnp7x-python3.13-types-mysqlclient-2.3.0.20261122 \
  /nix/store/1qwvp8s0pavhnd58cmjp7kwsppcvzxyk-python3.14-types-mysqlclient-2.3.0.20261122 \
  /nix/store/766nic0gdfs16yn26h3y8ajm4byvs14f-python3.14-types-mysqlclient-2.3.0.20261122-dist \
  /nix/store/y58849a3ah84lvyxkwyamdis99k3r4ga-python3.13-types-mysqlclient-2.3.0.20261122-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9dk505br74v5571q6aipd1jhjyg1w9fr-python3.13-types-mysqlclient-2.3.0.20261122 \
  /nix/store/wh97q5dy6ywsir955c2k5gnxvrhbd87k-python3.14-types-mysqlclient-2.3.0.20261122 \
  /nix/store/qbsvcwgw0akjr3g38ihzpba7vcxp7z0p-python3.13-types-mysqlclient-2.3.0.20261122-dist \
  /nix/store/gpwcjicgg9lhh1hqrr8byfrnifl5y74a-python3.14-types-mysqlclient-2.3.0.20261122-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.types-mysqlclient
- python314Packages.types-mysqlclient

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.types-mysqlclient
- python313Packages.types-mysqlclient

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.types-mysqlclient
- python314Packages.types-mysqlclient
