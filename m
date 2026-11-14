From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oh-my-zsh: 2026-11-02 -> 2026-11-25
Date: Sat, 14 Nov 2026 09:00:02 +0000
Message-ID: <587637.c6874889551@nixpkgs.nixlore.dev>
In-Reply-To: <587637@nixpkgs.nixlore.dev>
References: <587637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587637#issuecomment-6874889551
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587637`
Commit: [`ed4b3308afedd49cf8e79dd82a02d28cd457e8cd`](https://github.com/NixOS/nixpkgs/commit/ed4b3308afedd49cf8e79dd82a02d28cd457e8cd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ed4b3308afedd49cf8e79dd82a02d28cd457e8cd..pull/587637/head))
Merge: [`881084985887d5e7ac60e9194507e6172eac4539`](https://github.com/NixOS/nixpkgs/commit/881084985887d5e7ac60e9194507e6172eac4539)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43578071013/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fczpczhx2b5h5jcwv6q3k0199j4mkv7i-oh-my-zsh-2026-11-09
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qq6hdna0kfjj5bcp6wd52aarlifawl3f-oh-my-zsh-2026-11-09
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s687y4jbk7ghvflprbmjg7cmjb66gbxk-oh-my-zsh-2026-11-09
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- oh-my-zsh

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- oh-my-zsh

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- oh-my-zsh
