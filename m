From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] gimp: 3.0.4 -> 3.0.6
Date: Tue, 16 Dec 2025 02:18:39 +0000
Message-ID: <468706.c3658416861@nixpkgs.nixlore.dev>
In-Reply-To: <468706@nixpkgs.nixlore.dev>
References: <468706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468706#issuecomment-3658416861
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 468706`
Commit: [`cdee795ecf40d05c5ce2032ce3b1943819811ec2`](https://github.com/NixOS/nixpkgs/commit/cdee795ecf40d05c5ce2032ce3b1943819811ec2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cdee795ecf40d05c5ce2032ce3b1943819811ec2..pull/468706/head))
Merge: [`5e65bc16d7d1567c6fa3b5528e6bbd435780ba3a`](https://github.com/NixOS/nixpkgs/commit/5e65bc16d7d1567c6fa3b5528e6bbd435780ba3a)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20253940123

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-468706-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/3jyds6jl0wx80i7z329kbs7czw9vs0nh-gimp-with-plugins-3.0.6 \
  /nix/store/qwn31zci7scc1ydfl9a1pc1kzlapzqsx-gimp-3.0.6 \
  /nix/store/1zvg24vkja35475mfk7p9z6sf3gl9p2h-gimp-3.0.6-dev \
  /nix/store/pfj3swj0y03n54jz5r57sdnr6v4g84wx-gimp-3.0.6-devdoc \
  /nix/store/qkqa8pf7kq405jvj9p0gpgyia5ra0pmq-gmic-qt-gimp-3.5.0 \
  /nix/store/hjpvndjwc8m82qn2zx5n0hvc0wim8a3f-gimp-plugin-Lightning
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-468706-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/xgfysz2rpp40438yibavqj4sg65clisg-gimp-3.0.6 \
  /nix/store/bpnf3br965r00x7rlwlhzvg444qf6mn1-gimp-with-plugins-3.0.6 \
  /nix/store/69kwcn26ii2a3vssjvr7aw22j8kh3pnb-gimp-3.0.6-dev \
  /nix/store/jv2qy1afi6r2v7f2g0c74nhj7gmq4vv5-gimp-3.0.6-devdoc \
  /nix/store/3dgyyz8sqkab9qmq8kbfqj0yw1bx3pr0-gmic-qt-gimp-3.5.0 \
  /nix/store/l6a73dd1q920i2qsy0j2fjhgs96jyy9m-gimp-plugin-Lightning
```
---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- gimp3 (gimp3Plugins.gimp)
- gimp3-with-plugins
- gimp3.dev (gimp3Plugins.gimp.dev)
- gimp3.devdoc (gimp3Plugins.gimp.devdoc)
- gimp3Plugins.gmic
- gimp3Plugins.lightning

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- gimp3 (gimp3Plugins.gimp)
- gimp3-with-plugins
- gimp3.dev (gimp3Plugins.gimp.dev)
- gimp3.devdoc (gimp3Plugins.gimp.devdoc)
- gimp3Plugins.gmic
- gimp3Plugins.lightning

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
