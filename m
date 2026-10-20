From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fire-alpaca: init at 2.16.3
Date: Tue, 20 Oct 2026 06:48:56 +0000
Message-ID: <533820.c6285151329@nixpkgs.nixlore.dev>
In-Reply-To: <533820@nixpkgs.nixlore.dev>
References: <533820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533820#issuecomment-6285151329
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 533820`
Commit: [`6edfeb60078324c20ff6b498699fbca286fe88fa`](https://github.com/NixOS/nixpkgs/commit/6edfeb60078324c20ff6b498699fbca286fe88fa) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6edfeb60078324c20ff6b498699fbca286fe88fa..pull/533820/head))
Merge: [`ebf4674a430022380f177b76d27b4cd4ea993072`](https://github.com/NixOS/nixpkgs/commit/ebf4674a430022380f177b76d27b4cd4ea993072)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39381058213/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/szdvmjkqnlx9cmab0rkap8973c5lffqa-fire-alpaca-2.16.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7rxnh514684a2xxx1mh4nxjfaz4msc00-fire-alpaca-2.16.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- fire-alpaca

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- fire-alpaca
