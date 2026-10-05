From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yaziPlugins: update on 2026-10-05
Date: Mon, 05 Oct 2026 15:35:15 +0000
Message-ID: <570446.c5997729560@nixpkgs.nixlore.dev>
In-Reply-To: <570446@nixpkgs.nixlore.dev>
References: <570446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570446#issuecomment-5997729560
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`05a4e6e`](https://github.com/Defelo/nixpkgs-review-gha/commit/05a4e6e907ce02de573db6baa593b7f95a0a7deb))

Command: `nixpkgs-review pr 570446`
Commit: [`80ebf6ad5dd5ea81106ee398c7d542846a0fd6c2`](https://github.com/NixOS/nixpkgs/commit/80ebf6ad5dd5ea81106ee398c7d542846a0fd6c2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/80ebf6ad5dd5ea81106ee398c7d542846a0fd6c2..pull/570446/head))
Merge: [`cf2e8ba2aa454705b4597e5fdb0538653c2ee866`](https://github.com/NixOS/nixpkgs/commit/cf2e8ba2aa454705b4597e5fdb0538653c2ee866)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/37333530188/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/csiig95djkyvza8bzvah55i30h4y3ni3-yafg.yazi-0-unstable-2026-10-05 \
  /nix/store/mzbp8xl805mmdz8f2cqriyp83il52ivq-easyjump.yazi-5.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/gs00s8y63fdawvgl4ymdamcf4a8dv0iz-yafg.yazi-0-unstable-2026-10-05 \
  /nix/store/l3bij1fhd34nrxfql20gqkh2gi30j9zp-easyjump.yazi-5.0.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/vk407jv1nhj53hfhr0hp5d26x2fpdlxa-yafg.yazi-0-unstable-2026-10-05 \
  /nix/store/82rdm4rfshy8w6xddp9ldrayr4vk30ip-easyjump.yazi-5.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- yaziPlugins.yafg
- yaziPlugins.easyjump

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- yaziPlugins.yafg
- yaziPlugins.easyjump

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- yaziPlugins.easyjump
- yaziPlugins.yafg
