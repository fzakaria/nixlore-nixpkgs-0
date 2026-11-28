From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.humanbound-firewall: 0.3.4 -> 0.3.5
Date: Sat, 28 Nov 2026 02:52:38 +0000
Message-ID: <594412.c7232650497@nixpkgs.nixlore.dev>
In-Reply-To: <594412@nixpkgs.nixlore.dev>
References: <594412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594412#issuecomment-7232650497
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594412`
Commit: [`e4223cdccd682cb053386f065289af481b21eb2d`](https://github.com/NixOS/nixpkgs/commit/e4223cdccd682cb053386f065289af481b21eb2d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e4223cdccd682cb053386f065289af481b21eb2d..pull/594412/head))
Merge: [`64932fdd0f363d2b0dd584bfb10e821c431165c9`](https://github.com/NixOS/nixpkgs/commit/64932fdd0f363d2b0dd584bfb10e821c431165c9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46099095081/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4r41wjwi2z30lwcxi107mi6h9i2layvj-python3.13-humanbound-firewall-0.3.5 \
  /nix/store/sw6pz6m5b5rpr62f2pdhc50di1xs8jwf-python3.13-humanbound-firewall-0.3.5-dist \
  /nix/store/45fann0hyqzb44bmxzflxsjq0avhnyvf-python3.14-humanbound-firewall-0.3.5-dist \
  /nix/store/3ya1dcidhs93vss1bi14dg89b5k9fbib-python3.14-humanbound-firewall-0.3.5 \
  /nix/store/qfjny4p8q9ba5j5ldl4464lrim1r7iq0-python3.14-humanbound-2.15.0 \
  /nix/store/sgg1s9scl98396bbfnr76x3wz68sjf0z-python3.14-humanbound-2.15.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1d24a58ssysf1bcbfv20dxc372f3z12f-python3.13-humanbound-firewall-0.3.5-dist \
  /nix/store/3icr5zgh2435hmllx8rq7ai492xskhi8-python3.14-humanbound-firewall-0.3.5-dist \
  /nix/store/4c12fcmn82nadma9nxaf9bbszmg1pbsf-python3.13-humanbound-firewall-0.3.5 \
  /nix/store/gw6w2vwyk2lki034yqd27ck2y5nrkxhs-python3.14-humanbound-2.15.0-dist \
  /nix/store/hq9sjlwzsf0yz8ang63lmn6xirhdlxbx-python3.14-humanbound-2.15.0 \
  /nix/store/3f0jxm5xmcz58j38vvkh2jdbspqnw6q4-python3.14-humanbound-firewall-0.3.5
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1rk4qv9ls6x6xrrx2czv3k1rwp12yq7h-python3.14-humanbound-firewall-0.3.5-dist \
  /nix/store/x6k8kygmi819kkld2s32kb29c2lygxaj-python3.13-humanbound-firewall-0.3.5 \
  /nix/store/lr5pbd613rjsqb92ddsrvglw95pvp4pw-python3.13-humanbound-firewall-0.3.5-dist \
  /nix/store/ki113nyk4mn00dg4plrnbh3626qppajj-python3.14-humanbound-firewall-0.3.5
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.humanbound-firewall
- python314Packages.humanbound-firewall
- humanbound

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.humanbound-firewall
- python314Packages.humanbound-firewall
- humanbound

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- humanbound

  :white_check_mark: 2 packages built:

- python313Packages.humanbound-firewall
- python314Packages.humanbound-firewall
