From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intellij-idea: 2026.2.4 -> 2026.3
Date: Wed, 11 Nov 2026 12:22:48 +0000
Message-ID: <585986.c6795691679@nixpkgs.nixlore.dev>
In-Reply-To: <585986@nixpkgs.nixlore.dev>
References: <585986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585986#issuecomment-6795691679
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 585986`
Commit: [`fe391503587feabce5a9269e5103f3a23bf66dfd`](https://github.com/NixOS/nixpkgs/commit/fe391503587feabce5a9269e5103f3a23bf66dfd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fe391503587feabce5a9269e5103f3a23bf66dfd..pull/585986/head))
Merge: [`86dc6783ffc03b8c9934da034d8ac056ebac4765`](https://github.com/NixOS/nixpkgs/commit/86dc6783ffc03b8c9934da034d8ac056ebac4765)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43018509457/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gwqix0jdl8icdiblld0b8niq86bhcivw-intellij-idea-2026.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ij5mb8br47aq613329v6i60hd4j5ck6h-intellij-idea-2026.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r26v47sx653bam96vpbhkg9mcckrjqw7-intellij-idea-2026.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- intellij-idea

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- intellij-idea

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- intellij-idea
