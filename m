From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-tarpaulin: 0.37.5 -> 0.37.6
Date: Thu, 12 Nov 2026 19:15:44 +0000
Message-ID: <586819.c6833458959@nixpkgs.nixlore.dev>
In-Reply-To: <586819@nixpkgs.nixlore.dev>
References: <586819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586819#issuecomment-6833458959
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 586819`
Commit: [`98e389d4f36fced08105f34cd71fa8a3aacdbfa5`](https://github.com/NixOS/nixpkgs/commit/98e389d4f36fced08105f34cd71fa8a3aacdbfa5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/98e389d4f36fced08105f34cd71fa8a3aacdbfa5..pull/586819/head))
Merge: [`78fa16c32537e554ebc89e1f30e01ed73fb616b6`](https://github.com/NixOS/nixpkgs/commit/78fa16c32537e554ebc89e1f30e01ed73fb616b6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43286432144/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/87bji4wi7hprh2pq863j0v77ns29zcax-cargo-tarpaulin-0.37.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mydj5wns49y7yiavkz63znxmna3vkfyy-cargo-tarpaulin-0.37.6
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kj38swi2dglchf1zxci96qqy96ij13d6-cargo-tarpaulin-0.37.6
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cargo-tarpaulin

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cargo-tarpaulin

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- cargo-tarpaulin
