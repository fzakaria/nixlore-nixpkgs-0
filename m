From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aptakube: 1.22.3 -> 1.23.0
Date: Tue, 24 Nov 2026 22:02:26 +0000
Message-ID: <592456.c7145721291@nixpkgs.nixlore.dev>
In-Reply-To: <592456@nixpkgs.nixlore.dev>
References: <592456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592456#issuecomment-7145721291
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592456`
Commit: [`9c883d873b4fc8fabbcdc2c098f5f5722571865b`](https://github.com/NixOS/nixpkgs/commit/9c883d873b4fc8fabbcdc2c098f5f5722571865b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9c883d873b4fc8fabbcdc2c098f5f5722571865b..pull/592456/head))
Merge: [`bc4284a8f08423bd3e458ef632e5a497c855c01d`](https://github.com/NixOS/nixpkgs/commit/bc4284a8f08423bd3e458ef632e5a497c855c01d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45495276421/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/iy2hap6fbfkq2a0n9myyij2hwjrw9kqc-aptakube-1.23.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yyfh4qch412savxh684w7x8ma38yhcs0-aptakube-1.23.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- aptakube

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- aptakube
