From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yamlscript: 0.3.0 -> 0.3.5
Date: Thu, 22 Oct 2026 01:33:48 +0000
Message-ID: <566919.c6330523789@nixpkgs.nixlore.dev>
In-Reply-To: <566919@nixpkgs.nixlore.dev>
References: <566919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566919#issuecomment-6330523789
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 566919`
Commit: [`849856826f379efc23eb9c25f0762226aae770b5`](https://github.com/NixOS/nixpkgs/commit/849856826f379efc23eb9c25f0762226aae770b5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/849856826f379efc23eb9c25f0762226aae770b5..pull/566919/head))
Merge: [`ce18a4ffbe91851e0ca9ac771472b7b9e5a68761`](https://github.com/NixOS/nixpkgs/commit/ce18a4ffbe91851e0ca9ac771472b7b9e5a68761)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39704890967/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lh6j92sss5lqmilj6hhkgy6s30fffz68-yamlscript-0.3.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hxzaw7nq80m7245n4al2imzvdb4209rl-yamlscript-0.3.5
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d3nsdyxrizvh62c5n53lzwp1z0292ps6-yamlscript-0.3.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- yamlscript

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- yamlscript

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- yamlscript
