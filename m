From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goldilocks: 4.16.3 -> 4.16.5
Date: Sun, 29 Nov 2026 10:08:30 +0000
Message-ID: <594926.c7254235354@nixpkgs.nixlore.dev>
In-Reply-To: <594926@nixpkgs.nixlore.dev>
References: <594926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594926#issuecomment-7254235354
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594926`
Commit: [`f793a8fa0c821fe8d5e47102779b0953e903dadc`](https://github.com/NixOS/nixpkgs/commit/f793a8fa0c821fe8d5e47102779b0953e903dadc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f793a8fa0c821fe8d5e47102779b0953e903dadc..pull/594926/head))
Merge: [`7b7b7b125ec2f9c7efcb4fdc8425ce44df091d90`](https://github.com/NixOS/nixpkgs/commit/7b7b7b125ec2f9c7efcb4fdc8425ce44df091d90)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46249639363/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p1hiz5qh8nk4g1f7lfbbdq3if7c75kyx-goldilocks-4.16.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/493521pr0684pnfrf08nvrc9lxhlk1mi-goldilocks-4.16.5
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q7xb4vkab71nddsnkif0gzs4j22m8kxv-goldilocks-4.16.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- goldilocks

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- goldilocks

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- goldilocks
