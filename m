From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vanillara: 0-unstable-2026-11-13 -> 0-unstable-2026-11-18
Date: Mon, 30 Nov 2026 00:27:33 +0000
Message-ID: <595120.c7265286850@nixpkgs.nixlore.dev>
In-Reply-To: <595120@nixpkgs.nixlore.dev>
References: <595120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595120#issuecomment-7265286850
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595120`
Commit: [`df1465eb3099b7aac00a5c30071c1e11e1393f2f`](https://github.com/NixOS/nixpkgs/commit/df1465eb3099b7aac00a5c30071c1e11e1393f2f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/df1465eb3099b7aac00a5c30071c1e11e1393f2f..pull/595120/head))
Merge: [`d709c5a19c568f5ce94d1a56e6c4a8d7880d84c6`](https://github.com/NixOS/nixpkgs/commit/d709c5a19c568f5ce94d1a56e6c4a8d7880d84c6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46327910918/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n658s91rhqawchswl9ppwd21whngkwnl-vanillatd-0-unstable-2026-11-18 \
  /nix/store/ii09l95kb3wfdhxfmm9xd1p9vv2m9rdn-vanillara-0-unstable-2026-11-18
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dqyfyxjxc2smz6ixh1wrchglsfqllsz9-vanillatd-0-unstable-2026-11-18 \
  /nix/store/7psqspnb38yjq6ywfawzxfd6x03gyj72-vanillara-0-unstable-2026-11-18
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/01hszfl2qp95qyb9r0f0jidb6wxdmbwx-vanillatd-0-unstable-2026-11-18 \
  /nix/store/dyzvfyxym38fc38rgkn4h3g03qawzrp3-vanillara-0-unstable-2026-11-18
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- vanillatd
- vanillara

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- vanillara
- vanillatd

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- vanillara
- vanillatd
