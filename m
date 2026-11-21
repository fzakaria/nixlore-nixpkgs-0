From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kotlin-cli: 0.13.0 -> 0.14.1
Date: Sat, 21 Nov 2026 22:19:16 +0000
Message-ID: <591335.c7070098295@nixpkgs.nixlore.dev>
In-Reply-To: <591335@nixpkgs.nixlore.dev>
References: <591335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591335#issuecomment-7070098295
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 591335`
Commit: [`b5f1cd9c5dd399c02c400bb0c444628e155640fc`](https://github.com/NixOS/nixpkgs/commit/b5f1cd9c5dd399c02c400bb0c444628e155640fc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b5f1cd9c5dd399c02c400bb0c444628e155640fc..pull/591335/head))
Merge: [`292c94f0839f317caa2cd7e541fa2aab98eaaf61`](https://github.com/NixOS/nixpkgs/commit/292c94f0839f317caa2cd7e541fa2aab98eaaf61)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44955587880/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y90866kni987mfz55n7sj9izy7vvsxjq-kotlin-cli-0.14.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1yaszb0fmkr3grcxqcqzgnvji0chs9ky-kotlin-cli-0.14.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wbshid851cplfn9h17097b4zx4n42ksb-kotlin-cli-0.14.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kotlin-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kotlin-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- kotlin-cli
