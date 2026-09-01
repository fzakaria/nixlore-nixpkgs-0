From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yazi{-unwrapped}: 26.8.15 -> 26.9.1
Date: Tue, 01 Sep 2026 18:53:59 +0000
Message-ID: <558863.c5498832036@nixpkgs.nixlore.dev>
In-Reply-To: <558863@nixpkgs.nixlore.dev>
References: <558863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558863#issuecomment-5498832036
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`00a1ae2`](https://github.com/Defelo/nixpkgs-review-gha/commit/00a1ae218166f61cbae1a21295bc11f602d8c7c3))

Command: `nixpkgs-review pr 558863`
Commit: [`ffc7769e166a4f48258c53f5eb43f682f40c4315`](https://github.com/NixOS/nixpkgs/commit/ffc7769e166a4f48258c53f5eb43f682f40c4315) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ffc7769e166a4f48258c53f5eb43f682f40c4315..pull/558863/head))
Merge: [`d1c707257030172c6d1b7b46d2f0b35c45cabda4`](https://github.com/NixOS/nixpkgs/commit/d1c707257030172c6d1b7b46d2f0b35c45cabda4)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/33544245549/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/h4qpqgxn1x94i7vrbdjhb3qa2wm8fi48-yazi-26.9.1 \
  /nix/store/f7d6kjybcb6xq7jwl3gkfkqx4fn6sasx-yazi-26.9.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/27dkray8gfl1k46fqpym2hcb3vmyns53-yazi-26.9.1 \
  /nix/store/1lyb16qvs3368cb66wamrvalip5w2f8q-yazi-26.9.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/5r19q64hxj54gdjbkg5xy3imkgwlv8lq-yazi-26.9.1 \
  /nix/store/5irnfvimnb342brclp7jajzbv4aqshra-yazi-26.9.1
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
