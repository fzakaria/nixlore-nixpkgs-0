From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fatou: 0.26.1 -> 0.28.0
Date: Sun, 29 Nov 2026 05:57:56 +0000
Message-ID: <594884.c7251564424@nixpkgs.nixlore.dev>
In-Reply-To: <594884@nixpkgs.nixlore.dev>
References: <594884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594884#issuecomment-7251564424
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594884`
Commit: [`cf685f7a91f7bf84a0a20c1305dea49513252978`](https://github.com/NixOS/nixpkgs/commit/cf685f7a91f7bf84a0a20c1305dea49513252978) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cf685f7a91f7bf84a0a20c1305dea49513252978..pull/594884/head))
Merge: [`6cb1fa5bbbf61bb66aeebc5d371eca631fedc804`](https://github.com/NixOS/nixpkgs/commit/6cb1fa5bbbf61bb66aeebc5d371eca631fedc804)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46229895596/attempts/1

Download packages from cache:

- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cpf82mnb4q0a7n5fbi78lgi6gqqd54hv-fatou-0.27.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pw3m16z8zani79ncbqw7xgp7169p2nd5-fatou-0.27.0
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- fatou

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- fatou

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- fatou
