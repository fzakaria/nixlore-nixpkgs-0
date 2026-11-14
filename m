From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dita-ot: 4.4.1 -> 4.4.2
Date: Sat, 14 Nov 2026 23:01:37 +0000
Message-ID: <588349.c6885579502@nixpkgs.nixlore.dev>
In-Reply-To: <588349@nixpkgs.nixlore.dev>
References: <588349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588349#issuecomment-6885579502
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 588349`
Commit: [`b9958d38a5138e2848fbc47ae09f37f75116811c`](https://github.com/NixOS/nixpkgs/commit/b9958d38a5138e2848fbc47ae09f37f75116811c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b9958d38a5138e2848fbc47ae09f37f75116811c..pull/588349/head))
Merge: [`8bc03001faeb3a1719e5439ee5fd2e40f9ccf7a7`](https://github.com/NixOS/nixpkgs/commit/8bc03001faeb3a1719e5439ee5fd2e40f9ccf7a7)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43647837605/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/54c1z94ns93pcja0s5y2kj4cl3310ln4-dita-ot-4.4.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jhr43zqa61b1pcmyj3c0291p7f30y3im-dita-ot-4.4.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k6ms9kjav5r69fp0qr1plkbnydj2842n-dita-ot-4.4.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- dita-ot

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- dita-ot

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- dita-ot
