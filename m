From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openimagedenoise: 2.4.1 -> 2.5.1
Date: Sun, 25 Oct 2026 14:53:45 +0000
Message-ID: <527277.c6399147584@nixpkgs.nixlore.dev>
In-Reply-To: <527277@nixpkgs.nixlore.dev>
References: <527277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527277#issuecomment-6399147584
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 527277`
Commit: [`2a406b85cb9290fb68ea3ce5131a30885f17f8a0`](https://github.com/NixOS/nixpkgs/commit/2a406b85cb9290fb68ea3ce5131a30885f17f8a0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2a406b85cb9290fb68ea3ce5131a30885f17f8a0..pull/527277/head))
Merge: [`5cd87cb4148f73f3ceedf42c8bdc0d88d3196ffb`](https://github.com/NixOS/nixpkgs/commit/5cd87cb4148f73f3ceedf42c8bdc0d88d3196ffb)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40197726710/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7jsj4i7b1cfjqrcfw2n6lhhgch9916wv-openimagedenoise-2.5.1 \
  /nix/store/ss35nfyj40viirnmiq7mx477692a0mjz-blendfarm-1.1.6 \
  /nix/store/qxr7n5x9rvah19cznpkv3kxy5rwdbpdz-blender-5.2.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/a6i40kp6k1xmna6sldkjzfkhw25kzjdv-openimagedenoise-2.5.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wwyikcmn8pjr9jkgfa22q9xd32dpx3k3-openimagedenoise-2.5.1 \
  /nix/store/9j8n0i48yxmmqz0f5ghkzd6kjw3g7i15-blender-5.2.2
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- openimagedenoise
- blender
- blendfarm

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- openimagedenoise

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- blender
- openimagedenoise
