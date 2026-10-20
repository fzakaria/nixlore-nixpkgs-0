From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nadeshiko: init at 2.33.5
Date: Tue, 20 Oct 2026 04:45:33 +0000
Message-ID: <458373.c6283589780@nixpkgs.nixlore.dev>
In-Reply-To: <458373@nixpkgs.nixlore.dev>
References: <458373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458373#issuecomment-6283589780
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 458373`
Commit: [`0d71b7a05961d2c550891d75b902468db305ce66`](https://github.com/NixOS/nixpkgs/commit/0d71b7a05961d2c550891d75b902468db305ce66) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0d71b7a05961d2c550891d75b902468db305ce66..pull/458373/head))
Merge: [`397effb69129a63ca2b123c1eabd601d57e65314`](https://github.com/NixOS/nixpkgs/commit/397effb69129a63ca2b123c1eabd601d57e65314)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39369161629/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3fzcad8ysfhibn8v943kpfk2g50s8m3c-nadeshiko-2.33.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/b0693fcw9k3zjrvai9ynn5s2hv9qyx96-nadeshiko-2.33.5
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l81x1jr8rfw3f76qla2f80q0rx3xy6fa-nadeshiko-2.33.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- nadeshiko

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- nadeshiko

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- nadeshiko
