From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mscerts: 2026.7.1 -> 2026.8.28
Date: Fri, 23 Oct 2026 04:59:56 +0000
Message-ID: <557424.c6357766166@nixpkgs.nixlore.dev>
In-Reply-To: <557424@nixpkgs.nixlore.dev>
References: <557424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557424#issuecomment-6357766166
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 557424`
Commit: [`5b494d617bd7753875391cc887a3e762d17c0191`](https://github.com/NixOS/nixpkgs/commit/5b494d617bd7753875391cc887a3e762d17c0191) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5b494d617bd7753875391cc887a3e762d17c0191..pull/557424/head))
Merge: [`49d8ea0211648b1cdf5f362e530b9b74a95c104f`](https://github.com/NixOS/nixpkgs/commit/49d8ea0211648b1cdf5f362e530b9b74a95c104f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39903023636/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/szsnb3qjc2pkh65iqg83s7ic146kawks-python3.14-signify-0.9.3-dist \
  /nix/store/ajwmz269lyfqhdspwaqk4n4yvc8nllf3-python3.13-signify-0.9.3 \
  /nix/store/9ljjrw7hws9wmpw4h5zb1znmnnlx6mpd-python3.13-signify-0.9.3-dist \
  /nix/store/psirnmz0zqxl31i74skgw08zb6s9sgq6-python3.14-mscerts-2026.8.28 \
  /nix/store/1rn9p6f6fldgc9v9v7g7a2pxdc2zn0id-python3.13-mscerts-2026.8.28-dist \
  /nix/store/ndaqzl3pg3v4k18dpkynnslp8crm3dfn-python3.14-mscerts-2026.8.28-dist \
  /nix/store/wj7p4q301whp56nj5yz8c8bd9x65vp4d-python3.13-mscerts-2026.8.28 \
  /nix/store/0d2khh609k14jb54bfdwv70vwiriw9an-python3.14-signify-0.9.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vj0qwfdhs155msq5pqjwh4yqvjsfd0ra-python3.13-signify-0.9.3-dist \
  /nix/store/k5a2bvayglwnmimcqbndpn0ixrv7i5wg-python3.13-signify-0.9.3 \
  /nix/store/sfbswn7qgai6h8gcb8b73l11m0510n52-python3.14-mscerts-2026.8.28 \
  /nix/store/95kr6ziml5ykp19yy7m1fzw53ln5r1d4-python3.13-mscerts-2026.8.28 \
  /nix/store/vkqabyzw45vzq10l5v0haq7ap42hk4fk-python3.14-signify-0.9.3-dist \
  /nix/store/cz6hyyh73n395hpndmnpk0b5ck42pk34-python3.13-mscerts-2026.8.28-dist \
  /nix/store/fnf1s1h7cpcfqrnkg4dvw3lhpbkdd8qr-python3.14-mscerts-2026.8.28-dist \
  /nix/store/pdl0dwr1z93cbv0q4axx6kbp3f93gxja-python3.14-signify-0.9.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pkcaxz2zaqmsmid9h77ml54v939p67nb-python3.13-mscerts-2026.8.28 \
  /nix/store/r3x1ciad3ia7rwihksin77knn00n5qki-python3.14-mscerts-2026.8.28-dist \
  /nix/store/6mdysapa4l1dvjpi26kcgj1lfdm41vln-python3.14-mscerts-2026.8.28 \
  /nix/store/ibqdqazqnyfq6ffb8g4gsyb4d3djmhdn-python3.13-mscerts-2026.8.28-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.mscerts
- python314Packages.signify
- python314Packages.mscerts
- python313Packages.signify

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python314Packages.mscerts
- python314Packages.signify
- python313Packages.mscerts
- python313Packages.signify

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python313Packages.signify
- python314Packages.signify

  :white_check_mark: 2 packages built:

- python313Packages.mscerts
- python314Packages.mscerts
