From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] yaziPlugins: update on 2026-11-09
Date: Tue, 10 Nov 2026 02:42:19 +0000
Message-ID: <585556.c6757459925@nixpkgs.nixlore.dev>
In-Reply-To: <585556@nixpkgs.nixlore.dev>
References: <585556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585556#issuecomment-6757459925
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`272fbe1`](https://github.com/Defelo/nixpkgs-review-gha/commit/272fbe1ae308c5076fed59d02e08627e9e6fd39f))

Command: `nixpkgs-review pr 585556`
Commit: [`1cb617627adf24c78ade3dd1e531e0b83ca1e8d0`](https://github.com/NixOS/nixpkgs/commit/1cb617627adf24c78ade3dd1e531e0b83ca1e8d0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1cb617627adf24c78ade3dd1e531e0b83ca1e8d0..pull/585556/head))
Merge: [`1b68d6bf5bfc64f5c65891f55a57a085e0ba065b`](https://github.com/NixOS/nixpkgs/commit/1b68d6bf5bfc64f5c65891f55a57a085e0ba065b)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/42744136250/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/bnl6ipffl5k2ij33z6y50z6skpnv9b6g-projects.yazi-0-unstable-2026-11-02 \
  /nix/store/jv4gh14l96mvl68hlw3jlnj2swcl14r0-mount.yazi-0-unstable-2026-11-01 \
  /nix/store/hb0vhzf3g31jvjpd0684l2rfi7ifcsy6-sshfs.yazi-2.1.2 \
  /nix/store/afrhm8wyyvpdm8fh0ggncg12cqf4mx46-yatline.yazi-0.5.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/glldd2lwkj6v6zs9zfjl6w0mxndlhshl-sshfs.yazi-2.1.2 \
  /nix/store/50rlzhgh4x3imjqamd39p8zajbbvm4j3-yatline.yazi-0.5.1 \
  /nix/store/4x3jvi3cvnixvzcfyz0bmpmgclxqbggr-mount.yazi-0-unstable-2026-11-01 \
  /nix/store/p9iva1m9afadjc3dcvxbcha6wmxi33qk-projects.yazi-0-unstable-2026-11-02
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/gjfj1kxyb0lvffp08z0374cs3r9y75vz-projects.yazi-0-unstable-2026-11-02 \
  /nix/store/y9gswmwjlbm24p7aq7lmnkfmqhs8a1aw-sshfs.yazi-2.1.2 \
  /nix/store/12grflswj5d7770r0br6b0m48izpq5c2-yatline.yazi-0.5.1 \
  /nix/store/bkpsknhjbszqxx8nla0ga70jprqffnx8-mount.yazi-0-unstable-2026-11-01
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- yaziPlugins.projects
- yaziPlugins.yatline
- yaziPlugins.mount
- yaziPlugins.sshfs

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- yaziPlugins.projects
- yaziPlugins.sshfs
- yaziPlugins.yatline
- yaziPlugins.mount

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- yaziPlugins.mount
- yaziPlugins.projects
- yaziPlugins.sshfs
- yaziPlugins.yatline
