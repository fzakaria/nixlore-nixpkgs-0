From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asn1scc: 4.9.109.0 -> 4.9.170.0
Date: Fri, 27 Nov 2026 04:25:27 +0000
Message-ID: <593807.c7209786260@nixpkgs.nixlore.dev>
In-Reply-To: <593807@nixpkgs.nixlore.dev>
References: <593807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593807#issuecomment-7209786260
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593807`
Commit: [`30718fd76c85e9b03c9b79d8d060dfafc924ed03`](https://github.com/NixOS/nixpkgs/commit/30718fd76c85e9b03c9b79d8d060dfafc924ed03) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/30718fd76c85e9b03c9b79d8d060dfafc924ed03..pull/593807/head))
Merge: [`48390c04ed05e808fbd98c5cdf7e7b184126a9c6`](https://github.com/NixOS/nixpkgs/commit/48390c04ed05e808fbd98c5cdf7e7b184126a9c6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45939315175/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6cm9d63pr3v5bwvx8qgh3kv8cabs3s8i-asn1scc-4.9.170.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/a6y3y8yz9k6v0hfimcvnlsd0k25i2f0j-asn1scc-4.9.170.0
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
