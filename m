From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reposilite: 3.6.7 -> 3.6.8
Date: Fri, 27 Nov 2026 22:19:17 +0000
Message-ID: <594348.c7229226694@nixpkgs.nixlore.dev>
In-Reply-To: <594348@nixpkgs.nixlore.dev>
References: <594348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594348#issuecomment-7229226694
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594348`
Commit: [`a26e3b969c7c5a54518064960ab41676754a47bd`](https://github.com/NixOS/nixpkgs/commit/a26e3b969c7c5a54518064960ab41676754a47bd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a26e3b969c7c5a54518064960ab41676754a47bd..pull/594348/head))
Merge: [`2fb013a4273ffd02fccfd3d51ec18e09a53d8c49`](https://github.com/NixOS/nixpkgs/commit/2fb013a4273ffd02fccfd3d51ec18e09a53d8c49)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46075296051/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/a9swqslviz27bpkfr88fncw698dw248p-prometheus-3.6.8 \
  /nix/store/1ig0fc8hznj6ss4iqka9a394mc687k4d-Reposilite-3.6.8 \
  /nix/store/fzi7017hp6zgkj82309b4vpj5sal4j1p-groovy-3.6.8 \
  /nix/store/ay3jkjid687vz0nl35csh43qmck1lmqj-swagger-3.6.8 \
  /nix/store/6dd0hhrj50r440m2adsjqj8nwkk4hb76-migration-3.6.8 \
  /nix/store/081nbpb99libnb58q4sw3jjcq1qh348d-checksum-3.6.8
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/081nbpb99libnb58q4sw3jjcq1qh348d-checksum-3.6.8 \
  /nix/store/423ldbbnx8sl7xn0qmgbb3h0cq997azc-Reposilite-3.6.8 \
  /nix/store/ay3jkjid687vz0nl35csh43qmck1lmqj-swagger-3.6.8 \
  /nix/store/a9swqslviz27bpkfr88fncw698dw248p-prometheus-3.6.8 \
  /nix/store/6dd0hhrj50r440m2adsjqj8nwkk4hb76-migration-3.6.8 \
  /nix/store/fzi7017hp6zgkj82309b4vpj5sal4j1p-groovy-3.6.8
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/081nbpb99libnb58q4sw3jjcq1qh348d-checksum-3.6.8 \
  /nix/store/fzi7017hp6zgkj82309b4vpj5sal4j1p-groovy-3.6.8 \
  /nix/store/a9swqslviz27bpkfr88fncw698dw248p-prometheus-3.6.8 \
  /nix/store/6dd0hhrj50r440m2adsjqj8nwkk4hb76-migration-3.6.8 \
  /nix/store/n6x5xlzs9rh9ib3x7zd1dk7dlh4jp3ka-Reposilite-3.6.8 \
  /nix/store/ay3jkjid687vz0nl35csh43qmck1lmqj-swagger-3.6.8
```
---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- reposilitePlugins.checksum
- reposilitePlugins.migration
- reposilitePlugins.groovy
- reposilitePlugins.swagger
- reposilitePlugins.prometheus
- reposilite

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- reposilitePlugins.groovy
- reposilitePlugins.checksum
- reposilitePlugins.migration
- reposilitePlugins.prometheus
- reposilitePlugins.swagger
- reposilite

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 6 packages built:

- reposilite
- reposilitePlugins.checksum
- reposilitePlugins.groovy
- reposilitePlugins.migration
- reposilitePlugins.prometheus
- reposilitePlugins.swagger
