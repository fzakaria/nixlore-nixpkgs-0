From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packer: 1.16.2 -> 1.16.3
Date: Fri, 27 Nov 2026 10:27:33 +0000
Message-ID: <594002.c7215908941@nixpkgs.nixlore.dev>
In-Reply-To: <594002@nixpkgs.nixlore.dev>
References: <594002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594002#issuecomment-7215908941
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594002`
Commit: [`a5e8c4621f2532d30e233635f08db377df51e662`](https://github.com/NixOS/nixpkgs/commit/a5e8c4621f2532d30e233635f08db377df51e662) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a5e8c4621f2532d30e233635f08db377df51e662..pull/594002/head))
Merge: [`eff9348f0eef9103ed71d195f38ae67cd302cee1`](https://github.com/NixOS/nixpkgs/commit/eff9348f0eef9103ed71d195f38ae67cd302cee1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45980423830/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x0qn2zc4amlsjsh9jdfif6bn3296vd9b-packer-1.16.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qr2hpzvkj4a2wrkbhfa4zba619cvfz7c-packer-1.16.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/76xc5p66r5mzanvhmnl53jp0bl96gwqv-packer-1.16.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- packer

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- packer

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- packer
