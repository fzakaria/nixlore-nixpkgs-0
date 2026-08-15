From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yazi{-unwrapped}: 26.5.6 -> 26.8.15
Date: Sat, 15 Aug 2026 12:11:04 +0000
Message-ID: <552921.c5302161188@nixpkgs.nixlore.dev>
In-Reply-To: <552921@nixpkgs.nixlore.dev>
References: <552921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552921#issuecomment-5302161188
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`3e99927`](https://github.com/Defelo/nixpkgs-review-gha/commit/3e999274c00361af1c97924d1451b9daf75a7350))

Command: `nixpkgs-review pr 552921`
Commit: [`7c01cd72dcc091dc807e4a6aa5ad60becafe5401`](https://github.com/NixOS/nixpkgs/commit/7c01cd72dcc091dc807e4a6aa5ad60becafe5401) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7c01cd72dcc091dc807e4a6aa5ad60becafe5401..pull/552921/head))
Merge: [`8312f31f92093220370fc58326bc70b07880e809`](https://github.com/NixOS/nixpkgs/commit/8312f31f92093220370fc58326bc70b07880e809)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/31883027987/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/vdhpkwihw5l76aaclg5ncccxdj4fk1h1-yazi-26.8.15 \
  /nix/store/kns2sn8899d5vlffasbgz6s2ncad3jx7-yazi-26.8.15
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/xl14x4xq7pqc5bpsr0bsv4mhnw5wvx5k-yazi-26.8.15 \
  /nix/store/kn3clx70k8qbn05d8fqsm5s2hc39r7lk-yazi-26.8.15
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/5l76vv597rbfqrzv882xf1y78r47x021-yazi-26.8.15 \
  /nix/store/d4dxslzlx3igr7575b6d4kh39l2xajig-yazi-26.8.15
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- yazi
- yazi-unwrapped

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- yazi
- yazi-unwrapped

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- yazi
- yazi-unwrapped
