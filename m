From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] anytype: 0.50.5 -> 0.53.1
Date: Wed, 24 Dec 2025 13:59:41 +0000
Message-ID: <473571.c3689846785@nixpkgs.nixlore.dev>
In-Reply-To: <473571@nixpkgs.nixlore.dev>
References: <473571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473571#issuecomment-3689846785
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 473571`
Commit: [`7ad14f0d7784800463b594e42bc6378b236a44b6`](https://github.com/NixOS/nixpkgs/commit/7ad14f0d7784800463b594e42bc6378b236a44b6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7ad14f0d7784800463b594e42bc6378b236a44b6..pull/473571/head))
Merge: [`ca62fd9585162425cc309c5333c1cbf081778938`](https://github.com/NixOS/nixpkgs/commit/ca62fd9585162425cc309c5333c1cbf081778938)

Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/20487563735

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-473571-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/izkiyp0afm839lnk1infvz3c5r8i9ir3-anytype-heart-0.44.0-nightly.20251220.1 \
  /nix/store/78rdipsh0wdgng44dgd4y0df6pz9bjh2-anytype-0.53.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-473571-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/b6hrj890wsya6w5ffmv15hc3cl3hx2n4-anytype-0.53.1 \
  /nix/store/n4r2ls2ckyjf60wiz3a8isnds2028b2r-anytype-heart-0.44.0-nightly.20251220.1
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- anytype
- anytype-heart

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- anytype
- anytype-heart

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
