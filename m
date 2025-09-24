From: "PandapipBot" <PandapipBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.colcon-python-setup-py: init at 0.2.9
Date: Wed, 24 Sep 2025 18:04:51 +0000
Message-ID: <439269.c3330084357@nixpkgs.nixlore.dev>
In-Reply-To: <439269@nixpkgs.nixlore.dev>
References: <439269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439269#issuecomment-3330084357
X-GitHub-Login: PandapipBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 439269`
Commit: [`8efd565fbea5e5382796a93d1bbe11ba3c47718d`](https://github.com/NixOS/nixpkgs/commit/8efd565fbea5e5382796a93d1bbe11ba3c47718d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8efd565fbea5e5382796a93d1bbe11ba3c47718d..pull/439269/head))
Merge: [`5d0baa0de28f25f3f7954f990762b38a5c79380b`](https://github.com/NixOS/nixpkgs/commit/5d0baa0de28f25f3f7954f990762b38a5c79380b)

Logs: https://github.com/PandapipBot/nixpkgs-review-gha/actions/runs/17985108574

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-439269-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://pandapipbot.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  pandapipbot.cachix.org-1:KoP8jkkE4Imi5PWXZMCqLgbp++61etXQItI4bcZVBNo=
  ' \
  /nix/store/578z4gl2a3psach8nxr42vn1zl3bk23d-python3.12-colcon-python-setup-py-0.2.9 \
  /nix/store/dc0jpxf0v8nl6gy1xchbjasvj059246v-python3.12-colcon-python-setup-py-0.2.9-dist \
  /nix/store/h3626i0hdbkg0yan700ws42nafagjzpl-python3.13-colcon-python-setup-py-0.2.9 \
  /nix/store/w637k4qvxbp8znzkwrqicgq2sa0nyw6l-python3.13-colcon-python-setup-py-0.2.9-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-439269-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://pandapipbot.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  pandapipbot.cachix.org-1:KoP8jkkE4Imi5PWXZMCqLgbp++61etXQItI4bcZVBNo=
  ' \
  /nix/store/qnq74v0mp96rchqnkawg9024n772qfgh-python3.12-colcon-python-setup-py-0.2.9 \
  /nix/store/ib54l1sxcmpasc5bj6sxgmm35zpww02d-python3.12-colcon-python-setup-py-0.2.9-dist \
  /nix/store/bypz7xmawg2dzw8brnfsdq3rqzhdysvq-python3.13-colcon-python-setup-py-0.2.9 \
  /nix/store/q9rma55kqfxf4lllsxk6lv6xj8nfgv4z-python3.13-colcon-python-setup-py-0.2.9-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-439269-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://pandapipbot.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  pandapipbot.cachix.org-1:KoP8jkkE4Imi5PWXZMCqLgbp++61etXQItI4bcZVBNo=
  ' \
  /nix/store/0ar678s1chi4917r2k0l55k8g583sh39-python3.12-colcon-python-setup-py-0.2.9 \
  /nix/store/n275p89kj0lvscn2hr2r34hih1w8m3fw-python3.12-colcon-python-setup-py-0.2.9-dist \
  /nix/store/ni5babbia7dldhckbg0xj49a2j66nxl1-python3.13-colcon-python-setup-py-0.2.9 \
  /nix/store/nl7hxvma91c1fkd077vp0kf75pa2zzb4-python3.13-colcon-python-setup-py-0.2.9-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-439269-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://pandapipbot.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  pandapipbot.cachix.org-1:KoP8jkkE4Imi5PWXZMCqLgbp++61etXQItI4bcZVBNo=
  ' \
  /nix/store/67bpahb0fsb5vkyyrwgaqq4h8mg946z5-python3.12-colcon-python-setup-py-0.2.9 \
  /nix/store/1fwdrg9a8n4nbwpgljaxlfszgjzl9qy1-python3.12-colcon-python-setup-py-0.2.9-dist \
  /nix/store/3d5mfzr68rsksq3n7g9jm3kq6g1aj41k-python3.13-colcon-python-setup-py-0.2.9 \
  /nix/store/1iy9kl8dzq5sc3mbymvhymsqb6cfhmkx-python3.13-colcon-python-setup-py-0.2.9-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.colcon-python-setup-py
- python312Packages.colcon-python-setup-py.dist
- python313Packages.colcon-python-setup-py
- python313Packages.colcon-python-setup-py.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.colcon-python-setup-py
- python312Packages.colcon-python-setup-py.dist
- python313Packages.colcon-python-setup-py
- python313Packages.colcon-python-setup-py.dist

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python312Packages.colcon-python-setup-py
- python312Packages.colcon-python-setup-py.dist
- python313Packages.colcon-python-setup-py
- python313Packages.colcon-python-setup-py.dist

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python312Packages.colcon-python-setup-py
- python312Packages.colcon-python-setup-py.dist
- python313Packages.colcon-python-setup-py
- python313Packages.colcon-python-setup-py.dist
