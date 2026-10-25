From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-minimal-versions: init at 0.1.37
Date: Sun, 25 Oct 2026 22:24:25 +0000
Message-ID: <561567.c6404226111@nixpkgs.nixlore.dev>
In-Reply-To: <561567@nixpkgs.nixlore.dev>
References: <561567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561567#issuecomment-6404226111
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`188f101`](https://github.com/Defelo/nixpkgs-review-gha/commit/188f101b7b9390c21142c4e0dca1894707391690))

Command: `nixpkgs-review pr 561567`
Commit: [`56aac83284941e48391be19a76504cecd43c39a6`](https://github.com/NixOS/nixpkgs/commit/56aac83284941e48391be19a76504cecd43c39a6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/56aac83284941e48391be19a76504cecd43c39a6..pull/561567/head))
Merge: [`4e83d05ede61b247a0b1c70f184ae7db610b70ca`](https://github.com/NixOS/nixpkgs/commit/4e83d05ede61b247a0b1c70f184ae7db610b70ca)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/40239779689/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/d0s6xzqisch6f6fgcxnbb9fzd4rpr7c3-cargo-minimal-versions-0.1.37
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/x2caawj6vj9q31d9pfs087g70brs7src-cargo-minimal-versions-0.1.37
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/ckziylnmdb16j29nykn06kv5lpiqmzcj-cargo-minimal-versions-0.1.37
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cargo-minimal-versions

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cargo-minimal-versions

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- cargo-minimal-versions
