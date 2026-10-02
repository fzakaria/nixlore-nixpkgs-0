From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] helix, steelix: fix Haskell grammar heap corruption with GCC 16
Date: Fri, 02 Oct 2026 21:51:32 +0000
Message-ID: <569589.c5962053639@nixpkgs.nixlore.dev>
In-Reply-To: <569589@nixpkgs.nixlore.dev>
References: <569589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569589#issuecomment-5962053639
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a0a3a8d`](https://github.com/Defelo/nixpkgs-review-gha/commit/a0a3a8d4d39bb1d3194f269c61a9b7e3ef2e8bb9))

Command: `nixpkgs-review pr 569589`
Commit: [`5f8720ba2e735b23dffd2b423b0372f96741714c`](https://github.com/NixOS/nixpkgs/commit/5f8720ba2e735b23dffd2b423b0372f96741714c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5f8720ba2e735b23dffd2b423b0372f96741714c..pull/569589/head))
Merge: [`dbdc155e19211fa10ac36d87f630de847a0def00`](https://github.com/NixOS/nixpkgs/commit/dbdc155e19211fa10ac36d87f630de847a0def00)

Logs: https://github.com/aciceri/nixpkgs-review-gha/actions/runs/37067775119/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/p8psdpsy5ngzwqjvnaqabcy9kg6qrpfx-evil-helix-20250915 \
  /nix/store/hx54zw3v2jx0vpfa9jf53wga0vj26yq2-helix-25.07.1 \
  /nix/store/336ig3kx45mlcdcq92546dnxw2afzf9c-steelix-0-unstable-2026-09-26
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/d8qxw4va41cp1l34gil1v1p8zsi5iciw-steelix-0-unstable-2026-09-26 \
  /nix/store/c9am7d15gs1q973d400qf53j6ilzyrik-evil-helix-20250915 \
  /nix/store/8m3qmdz8b7lsj9nzzbsi8qf2307xkj5x-helix-25.07.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/kay2i61vpaq1li2jx5vs63hs38s6v0hg-helix-25.07.1 \
  /nix/store/hf8fv90rb88nkzfs4hzhc4arw6skiy98-steelix-0-unstable-2026-09-26 \
  /nix/store/vbg921lvykmv38ds6m52h74x76zqyx0g-evil-helix-20250915
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- steelix
- helix
- evil-helix

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- evil-helix
- steelix
- helix

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 3 packages built:

- evil-helix
- helix
- steelix
