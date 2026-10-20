From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] togo: init at 1.1.0
Date: Tue, 20 Oct 2026 22:02:53 +0000
Message-ID: <433911.c6302739205@nixpkgs.nixlore.dev>
In-Reply-To: <433911@nixpkgs.nixlore.dev>
References: <433911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433911#issuecomment-6302739205
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 433911`
Commit: [`76d0385c4175945e9ca65c19a9e987d3c76278c6`](https://github.com/NixOS/nixpkgs/commit/76d0385c4175945e9ca65c19a9e987d3c76278c6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/76d0385c4175945e9ca65c19a9e987d3c76278c6..pull/433911/head))
Merge: [`0aa4c5fe46e065a5e0f1f7768bd9463407d6903a`](https://github.com/NixOS/nixpkgs/commit/0aa4c5fe46e065a5e0f1f7768bd9463407d6903a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39503770535/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rag4wnaqr43pmkkhimb85j5a1gxmxb0s-togo-1.1.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5skic96yw5158209k3a2adh1iafqc7n3-togo-1.1.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q4ngl3ii4dgdmhfyp5m0rdp7nwjcy8pg-togo-1.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- togo

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- togo

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- togo
