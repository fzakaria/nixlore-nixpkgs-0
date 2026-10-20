From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] word-snatchers-cli: init at 4.3.0
Date: Tue, 20 Oct 2026 03:06:51 +0000
Message-ID: <433876.c6282390248@nixpkgs.nixlore.dev>
In-Reply-To: <433876@nixpkgs.nixlore.dev>
References: <433876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433876#issuecomment-6282390248
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 433876`
Commit: [`f8ee69af6508ffe10a9eff8d31b50d862f3a0d97`](https://github.com/NixOS/nixpkgs/commit/f8ee69af6508ffe10a9eff8d31b50d862f3a0d97) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f8ee69af6508ffe10a9eff8d31b50d862f3a0d97..pull/433876/head))
Merge: [`6c4a8847776d1263599cb8f61a666188851e9c13`](https://github.com/NixOS/nixpkgs/commit/6c4a8847776d1263599cb8f61a666188851e9c13)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39361827753/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kkhljj6zia3qvizypd7g8zglyx61zcrx-word-snatchers-cli-4.1.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jcb4766jbk247wn98vqz4akqx1nr5fza-word-snatchers-cli-4.1.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ffl9w8i5c63pgxd47739nzapah8cphq6-word-snatchers-cli-4.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- word-snatchers-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- word-snatchers-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- word-snatchers-cli
