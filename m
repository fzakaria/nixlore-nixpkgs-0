From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tirith: 0.2.12 -> 0.3.1
Date: Sun, 10 May 2026 14:55:33 +0000
Message-ID: <518701.c4415581419@nixpkgs.nixlore.dev>
In-Reply-To: <518701@nixpkgs.nixlore.dev>
References: <518701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518701#issuecomment-4415581419
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 518701`
Commit: [`f62620fa3d60c9d9af2626f9f96194c661027b56`](https://github.com/NixOS/nixpkgs/commit/f62620fa3d60c9d9af2626f9f96194c661027b56) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f62620fa3d60c9d9af2626f9f96194c661027b56..pull/518701/head))
Merge: [`c5db72733c5fabd592a1e298f6a40037646392c1`](https://github.com/NixOS/nixpkgs/commit/c5db72733c5fabd592a1e298f6a40037646392c1)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/25631290153

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-518701-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/apjq6lz8ws10rwcdh0fvpg2lka4mcz1x-config-nix-unit \
  /nix/store/r8kamp4ir4zfv16zza6nz015anfzsywa-tirith-0.3.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-518701-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/azwx34crpkfrx1av7x16zj0rls5zgzmw-config-nix-unit \
  /nix/store/ilji5cz6pjx45s8zl651dwr8h1hslp6s-tirith-0.3.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-518701-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/g20cpnlbyrgrdcpdzjliwz7jq289jpdp-config-nix-unit \
  /nix/store/7r5mmjkrbc2anj8bipknpwcq8qxhbz78-tirith-0.3.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-518701-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/74j3gc0z4h3iswk1p72x1lgq2v3ywqyb-config-nix-unit \
  /nix/store/rx69dvpvkpyqn3i4vls4p78gyvgy6sp6-tirith-0.3.1
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- tests.config-nix-unit
- tirith

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- tests.config-nix-unit
- tirith

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- tests.config-nix-unit
- tirith

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- tests.config-nix-unit
- tirith
