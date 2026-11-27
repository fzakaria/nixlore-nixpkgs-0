From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starfetch: 0.0.4 -> 0.0.5
Date: Fri, 27 Nov 2026 22:56:18 +0000
Message-ID: <594212.c7229740225@nixpkgs.nixlore.dev>
In-Reply-To: <594212@nixpkgs.nixlore.dev>
References: <594212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594212#issuecomment-7229740225
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594212`
Commit: [`b6f093ed1e5d6117717c00a6389bf8476ade81b4`](https://github.com/NixOS/nixpkgs/commit/b6f093ed1e5d6117717c00a6389bf8476ade81b4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b6f093ed1e5d6117717c00a6389bf8476ade81b4..pull/594212/head))
Merge: [`3a83be94a93ee887510cf6b89c3119e5b545fde5`](https://github.com/NixOS/nixpkgs/commit/3a83be94a93ee887510cf6b89c3119e5b545fde5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46078706195/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9bc1ml76bc57j2038cyfqv5140vbkkpl-starfetch-0.0.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z2xm7c7vs3ib25s5jmn92llhy9c0i2q3-starfetch-0.0.5
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3hgykza02ivvd063jg7bhb0ghdr3d96p-starfetch-0.0.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- starfetch

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- starfetch

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- starfetch
