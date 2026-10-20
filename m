From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frezze: init at 0.1.3
Date: Tue, 20 Oct 2026 01:13:57 +0000
Message-ID: <450501.c6280998493@nixpkgs.nixlore.dev>
In-Reply-To: <450501@nixpkgs.nixlore.dev>
References: <450501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450501#issuecomment-6280998493
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 450501`
Commit: [`471e37b9cd1e42fca7682b4e7b5b5f5f8c36e222`](https://github.com/NixOS/nixpkgs/commit/471e37b9cd1e42fca7682b4e7b5b5f5f8c36e222) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/471e37b9cd1e42fca7682b4e7b5b5f5f8c36e222..pull/450501/head))
Merge: [`6904ae7fdff9414039d63a4b42dcdcc1ac391c51`](https://github.com/NixOS/nixpkgs/commit/6904ae7fdff9414039d63a4b42dcdcc1ac391c51)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39351400209/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/50n4is1xjnsk12s7xiz07hddhjlplri9-frezze-0.1.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zcm5w1iwdnvl0dd9lj876wfb6pmlb5j5-frezze-0.1.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jm34pgdapvxrbnrns68bywmj95a6afds-frezze-0.1.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- frezze

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- frezze

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- frezze
