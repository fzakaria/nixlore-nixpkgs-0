From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aiken: 1.1.23 -> 1.1.24
Date: Sat, 26 Sep 2026 15:52:10 +0000
Message-ID: <567187.c5847636653@nixpkgs.nixlore.dev>
In-Reply-To: <567187@nixpkgs.nixlore.dev>
References: <567187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567187#issuecomment-5847636653
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`05be241`](https://github.com/Defelo/nixpkgs-review-gha/commit/05be2410ba6775b612fe733127703ec71b3b3425))

Command: `nixpkgs-review pr 567187`
Commit: [`990a62071508dc767912d6d9d8ce6fe4a99139f3`](https://github.com/NixOS/nixpkgs/commit/990a62071508dc767912d6d9d8ce6fe4a99139f3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/990a62071508dc767912d6d9d8ce6fe4a99139f3..pull/567187/head))
Merge: [`6695b11ded032da88b7afbff7742c42c47a166e6`](https://github.com/NixOS/nixpkgs/commit/6695b11ded032da88b7afbff7742c42c47a166e6)

Logs: https://github.com/aciceri/nixpkgs-review-gha/actions/runs/36252517595/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/kn6xyb76v1zrnlfmw4is1hddw7rwfli8-aiken-1.1.24
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/2gj8g12hs70z9mq46ybdla8c3x6pjpc0-aiken-1.1.24
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/hqqpzhlzwvnqjbmv0g4zxbxa9ygv0jx4-aiken-1.1.24
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- aiken

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- aiken

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- aiken
