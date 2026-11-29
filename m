From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wordcraft: 0.18.1 -> 0.19.1
Date: Sun, 29 Nov 2026 00:37:57 +0000
Message-ID: <594758.c7248246371@nixpkgs.nixlore.dev>
In-Reply-To: <594758@nixpkgs.nixlore.dev>
References: <594758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594758#issuecomment-7248246371
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594758`
Commit: [`f73356903dc02042fa5126489c42cbbc404c4e3a`](https://github.com/NixOS/nixpkgs/commit/f73356903dc02042fa5126489c42cbbc404c4e3a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f73356903dc02042fa5126489c42cbbc404c4e3a..pull/594758/head))
Merge: [`806e9bf766daa39c255463a06df6d0b818352784`](https://github.com/NixOS/nixpkgs/commit/806e9bf766daa39c255463a06df6d0b818352784)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46203954106/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0zc32lscqm5x4a9jdivwbwifhg80adwi-wordcraft-0.19.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/izlkz6b344xq77392jpxdkx1wgv7p67v-wordcraft-0.19.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p23qr9zdfj71jrawqcdgjf8q9hl09y2y-wordcraft-0.19.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- wordcraft

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- wordcraft

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- wordcraft
