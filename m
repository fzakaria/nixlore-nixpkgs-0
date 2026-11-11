From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simplebluez: 1.3.0 -> 1.4.0
Date: Wed, 11 Nov 2026 19:35:59 +0000
Message-ID: <585099.c6805437345@nixpkgs.nixlore.dev>
In-Reply-To: <585099@nixpkgs.nixlore.dev>
References: <585099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585099#issuecomment-6805437345
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`272fbe1`](https://github.com/Defelo/nixpkgs-review-gha/commit/272fbe1ae308c5076fed59d02e08627e9e6fd39f))

Command: `nixpkgs-review pr 585099`
Commit: [`1c76e2aa16008fdbbf80f1268f2353f8709ba027`](https://github.com/NixOS/nixpkgs/commit/1c76e2aa16008fdbbf80f1268f2353f8709ba027) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1c76e2aa16008fdbbf80f1268f2353f8709ba027..pull/585099/head))
Merge: [`6364516feb15a6e0f18427cb4b524ec546e13673`](https://github.com/NixOS/nixpkgs/commit/6364516feb15a6e0f18427cb4b524ec546e13673)

Logs: https://github.com/aciceri/nixpkgs-review-gha/actions/runs/43087966414/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/k6phmz9l8rcqdp10gmik6xb5xk0hsd2l-simplebluez-1.4.0 \
  /nix/store/kkm32z9gw8by8x267fv1x78i3a32rsqn-simplebluez-1.4.0-dev
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/7j59cg91mi84czyw6nadazb71mp3phk5-simplebluez-1.4.0 \
  /nix/store/qpwrvzwsq045h72xn5s9fii3qmz2r74x-simplebluez-1.4.0-dev
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- simplebluez

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- simplebluez

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
