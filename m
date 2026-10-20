From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] censor: 0.10.1 -> 0.10.2
Date: Tue, 20 Oct 2026 11:13:11 +0000
Message-ID: <573777.c6289576442@nixpkgs.nixlore.dev>
In-Reply-To: <573777@nixpkgs.nixlore.dev>
References: <573777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573777#issuecomment-6289576442
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 573777`
Commit: [`1f65067a81f7373b9df353b7351b87e768385836`](https://github.com/NixOS/nixpkgs/commit/1f65067a81f7373b9df353b7351b87e768385836) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1f65067a81f7373b9df353b7351b87e768385836..pull/573777/head))
Merge: [`034c72b0fb83ae368f23ac022a0da8b678ade1ad`](https://github.com/NixOS/nixpkgs/commit/034c72b0fb83ae368f23ac022a0da8b678ade1ad)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39412784161/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pz7scg2axhljy6xyqh5hgh4m9hr4jw1z-censor-0.10.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1pm5ygvasq61nkshdmz7qm6yh430v5jp-censor-0.10.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/igd8dzvvr5gg05ydapr2189llrx54a3l-censor-0.10.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- censor

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- censor

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- censor
