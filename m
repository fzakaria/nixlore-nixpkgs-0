From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] commons-daemon: 1.5.1 -> 1.6.1
Date: Fri, 30 Oct 2026 10:20:01 +0000
Message-ID: <579463.c6520365919@nixpkgs.nixlore.dev>
In-Reply-To: <579463@nixpkgs.nixlore.dev>
References: <579463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579463#issuecomment-6520365919
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 579463`
Commit: [`d46232ad879de52ca686d4518c68120403f084c7`](https://github.com/NixOS/nixpkgs/commit/d46232ad879de52ca686d4518c68120403f084c7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d46232ad879de52ca686d4518c68120403f084c7..pull/579463/head))
Merge: [`4751d7bfe935dfef1894bede33ccd822ad98c6a8`](https://github.com/NixOS/nixpkgs/commit/4751d7bfe935dfef1894bede33ccd822ad98c6a8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41038577541/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k48ky8gz2ffcigzvf8s247f30qiwf1hm-commons-daemon-1.6.1 \
  /nix/store/lipgyhzbi6zq3qy1d2j12mdq6n834z89-omada-software-controller-6.3.0.45 \
  /nix/store/1zdxlrnv3bghzrqvvpnpnvd3nbshlf1j-jsvc-1.6.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4glq67ky0ahqv0d25vkg7l5ychhg9fqf-jsvc-1.6.1 \
  /nix/store/r3z3rws8f2fh3bpjmgdbfdrmixysqynn-commons-daemon-1.6.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p1fj0p32cszavywziji72hnlw84h0nkl-commons-daemon-1.6.1
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- commons-daemon
- omada-software-controller
- jsvc

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- commons-daemon
- jsvc

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- jsvc

  :white_check_mark: 1 package built:

- commons-daemon
