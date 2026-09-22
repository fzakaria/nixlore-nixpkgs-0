From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yaziPlugins: update on 2026-09-21
Date: Tue, 22 Sep 2026 04:35:22 +0000
Message-ID: <565620.c5771263709@nixpkgs.nixlore.dev>
In-Reply-To: <565620@nixpkgs.nixlore.dev>
References: <565620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565620#issuecomment-5771263709
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`05be241`](https://github.com/Defelo/nixpkgs-review-gha/commit/05be2410ba6775b612fe733127703ec71b3b3425))

Command: `nixpkgs-review pr 565620`
Commit: [`ad22b4784fff36315189dfc1c962e91045c6c76a`](https://github.com/NixOS/nixpkgs/commit/ad22b4784fff36315189dfc1c962e91045c6c76a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ad22b4784fff36315189dfc1c962e91045c6c76a..pull/565620/head))
Merge: [`a7f41e3697b5d312abeddb369fdefe19143bc814`](https://github.com/NixOS/nixpkgs/commit/a7f41e3697b5d312abeddb369fdefe19143bc814)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/35687243416/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/xdqzddmjc2xpxp2k3pk8sb05idwnvcbq-vcs-files.yazi-0-unstable-2026-09-18 \
  /nix/store/dm44v1wxr2slgmfk6f667jplxii6byb8-projects.yazi-0-unstable-2026-09-19 \
  /nix/store/sgw5fvhk84l871n2ygfkknfarhb58jmm-git.yazi-0-unstable-2026-09-18 \
  /nix/store/y8j9x5b1rpfsdyvj4nnw2fjc7wnhf115-piper.yazi-0-unstable-2026-09-18 \
  /nix/store/p6psmzchxjp55qvjqvnyhhx1nird24if-zoom.yazi-0-unstable-2026-09-18
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/brkrn32iwdvlmny57day0gpzvjnhhn9h-git.yazi-0-unstable-2026-09-18 \
  /nix/store/0yzn6srj8j87m4hccg1izncr263hrvpf-zoom.yazi-0-unstable-2026-09-18 \
  /nix/store/78z3yrznrmwb0f6k1xyj4qz6vh9mncww-vcs-files.yazi-0-unstable-2026-09-18 \
  /nix/store/7ddql9zp9lyh9m9f5piz49bdqqxrz5wd-projects.yazi-0-unstable-2026-09-19 \
  /nix/store/jslpdib95x5dn74h30nfhyx0750qywv0-piper.yazi-0-unstable-2026-09-18
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/psr4nxb9agbghpyarzgi90iziiqnd11v-zoom.yazi-0-unstable-2026-09-18 \
  /nix/store/jngyizm4r2q6hlk5sdiqmk1cs1xc6377-git.yazi-0-unstable-2026-09-18 \
  /nix/store/csdgfd5qw7iiqg5pzmdb7ciqp466x1y3-projects.yazi-0-unstable-2026-09-19 \
  /nix/store/0fdf3d7wlwmshbvs1sm1b506da90afmn-vcs-files.yazi-0-unstable-2026-09-18 \
  /nix/store/fhzsfwxvrvcd11bqg8gjw3s4dlm6f6kh-piper.yazi-0-unstable-2026-09-18
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- yaziPlugins.git
- yaziPlugins.vcs-files
- yaziPlugins.zoom
- yaziPlugins.piper
- yaziPlugins.projects

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- yaziPlugins.git
- yaziPlugins.vcs-files
- yaziPlugins.zoom
- yaziPlugins.piper
- yaziPlugins.projects

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 5 packages built:

- yaziPlugins.git
- yaziPlugins.piper
- yaziPlugins.projects
- yaziPlugins.vcs-files
- yaziPlugins.zoom
