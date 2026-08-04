From: "Misaka13514" <Misaka13514@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] charles: 5.1 -> 5.2.1
Date: Tue, 04 Aug 2026 02:23:30 +0000
Message-ID: <549007.c5173877486@nixpkgs.nixlore.dev>
In-Reply-To: <549007@nixpkgs.nixlore.dev>
References: <549007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549007#issuecomment-5173877486
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d38b08f`](https://github.com/Defelo/nixpkgs-review-gha/commit/d38b08f110875ab5d71a2c3f9f316e7c28d16c40))

Command: `nixpkgs-review pr 549007`
Commit: [`f29d6965f6f4b138fdadf814c58c25ae3d73ef2b`](https://github.com/NixOS/nixpkgs/commit/f29d6965f6f4b138fdadf814c58c25ae3d73ef2b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f29d6965f6f4b138fdadf814c58c25ae3d73ef2b..pull/549007/head))
Merge: [`91647fe11298625deae1c837063b6dab71633896`](https://github.com/NixOS/nixpkgs/commit/91647fe11298625deae1c837063b6dab71633896)

Logs: https://github.com/Misaka13514/nixpkgs-review-gha/actions/runs/30871436258/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/a02vybj824z2624ir8xbl8zc0b58sb36-charles-5.2.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/56bs5119lww1rsqmc3cm9ma1hl7hic47-charles-5.2.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/l1a8wcgawnga6mdm89c0hgki1rc6cc58-charles-5.2.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- charles (charles5)

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- charles (charles5)

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- charles (charles5)
