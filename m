From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asn1scc: 4.9.69.0 -> 4.9.109.0
Date: Tue, 17 Nov 2026 06:25:53 +0000
Message-ID: <588489.c6940579233@nixpkgs.nixlore.dev>
In-Reply-To: <588489@nixpkgs.nixlore.dev>
References: <588489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588489#issuecomment-6940579233
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 588489`
Commit: [`2482c7418c0187e1cea1ce45466ed7b338c17c7d`](https://github.com/NixOS/nixpkgs/commit/2482c7418c0187e1cea1ce45466ed7b338c17c7d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2482c7418c0187e1cea1ce45466ed7b338c17c7d..pull/588489/head))
Merge: [`b89f1683240fbe8ab574991563d3ff87516d766c`](https://github.com/NixOS/nixpkgs/commit/b89f1683240fbe8ab574991563d3ff87516d766c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44007628534/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/91026ljawcfbpmhb8gchach1jcjg6l3l-asn1scc-4.9.109.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x2y1c9h4i6rvndqviyy7iqyf79r77nyl-asn1scc-4.9.109.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- asn1scc

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- asn1scc

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- asn1scc
