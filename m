From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafanaPlugins.grafana-exploretraces-app: 2.2.1 -> 3.2.0
Date: Mon, 19 Oct 2026 11:30:42 +0000
Message-ID: <575645.c6266179405@nixpkgs.nixlore.dev>
In-Reply-To: <575645@nixpkgs.nixlore.dev>
References: <575645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575645#issuecomment-6266179405
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 575645`
Commit: [`247ad0a4c2d693b3e1536a472398abdad70e731c`](https://github.com/NixOS/nixpkgs/commit/247ad0a4c2d693b3e1536a472398abdad70e731c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/247ad0a4c2d693b3e1536a472398abdad70e731c..pull/575645/head))
Merge: [`deb9b7aa6a1353756a51d441dbf3e72800c93718`](https://github.com/NixOS/nixpkgs/commit/deb9b7aa6a1353756a51d441dbf3e72800c93718)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39244657050/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2nfw82nnmvmx3w15z0zgpx4l113yngnf-grafana-exploretraces-app-3.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pl5hlhxbrh2gsa4yaqmk4kmxp0svsq7a-grafana-exploretraces-app-3.0.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ypqrbpdwa4xz5z3n4iw02pnmippl8llj-grafana-exploretraces-app-3.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- grafanaPlugins.grafana-exploretraces-app

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- grafanaPlugins.grafana-exploretraces-app

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- grafanaPlugins.grafana-exploretraces-app
