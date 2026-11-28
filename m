From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] muse-code: 1.4.23 -> 1.4.25
Date: Sat, 28 Nov 2026 23:58:59 +0000
Message-ID: <594782.c7247791369@nixpkgs.nixlore.dev>
In-Reply-To: <594782@nixpkgs.nixlore.dev>
References: <594782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594782#issuecomment-7247791369
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594782`
Commit: [`019068316576e783bc183eaff6bc3768b5b08d53`](https://github.com/NixOS/nixpkgs/commit/019068316576e783bc183eaff6bc3768b5b08d53) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/019068316576e783bc183eaff6bc3768b5b08d53..pull/594782/head))
Merge: [`70cb365ac2c9f04b95c7e58103783b760da01822`](https://github.com/NixOS/nixpkgs/commit/70cb365ac2c9f04b95c7e58103783b760da01822)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46203698334/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hlnp5dysmnl4brl4mfib79b76zbacwi2-muse-code-1.4.25
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5vjvgkd9y9h4jl6p1dzhidrac63aps6s-muse-code-1.4.25
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d9cyymf6qv4jyr0fsbds97l8wddcpqjf-muse-code-1.4.25
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- muse-code

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- muse-code

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- muse-code
