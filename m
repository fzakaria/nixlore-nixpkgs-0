From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ansible-builder: 3.1.1 -> 3.2.0
Date: Tue, 20 Oct 2026 10:36:18 +0000
Message-ID: <573841.c6288981979@nixpkgs.nixlore.dev>
In-Reply-To: <573841@nixpkgs.nixlore.dev>
References: <573841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573841#issuecomment-6288981979
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 573841`
Commit: [`fb5105988cb7f06662470883c9e36f03171909ad`](https://github.com/NixOS/nixpkgs/commit/fb5105988cb7f06662470883c9e36f03171909ad) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fb5105988cb7f06662470883c9e36f03171909ad..pull/573841/head))
Merge: [`8b29853aa102868f86faf97e2f5cfb34c1551e3e`](https://github.com/NixOS/nixpkgs/commit/8b29853aa102868f86faf97e2f5cfb34c1551e3e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39408250726/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n2k6k8whmynfvqhrqzcsrwsyjkf983w7-python3.14-ansible-builder-3.2.0 \
  /nix/store/ffzia3wh74qzi4as2wzp9r5gkgg3bdgb-python3.13-ansible-builder-3.2.0-dist \
  /nix/store/hkhl5kbvv4scqad3ahpq35ria3gf3885-ansible-navigator-26.9.0 \
  /nix/store/yw6nmww7pr5dbvi1rljpm6jc5fc8md09-python3.14-ansible-builder-3.2.0 \
  /nix/store/njaiq7d4acki8cyx38y1cchsb824g6wd-python3.14-ansible-builder-3.2.0-dist \
  /nix/store/zfz30nl7cq3ppqay7jaz2ngsj2i45bsb-python3.14-ansible-builder-3.2.0-dist \
  /nix/store/a5j4imr214s21ipk20jqccv5h4av2xd7-ansible-navigator-26.9.0-dist \
  /nix/store/ccyg6cf2qaxkfwsf69ahnwl3kgrvhxsx-python3.13-ansible-builder-3.2.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/42vxf49cmh8nmy7zf8n8s9yw9lhli1gw-ansible-navigator-26.9.0-dist \
  /nix/store/g4kjdhnjiidk3pylyrnygd5fz8wq9r7f-python3.14-ansible-builder-3.2.0 \
  /nix/store/a88ijngr32kll849l987952radah9cky-python3.13-ansible-builder-3.2.0 \
  /nix/store/a7kj583w99z547lkf299wid2y06bhb5r-ansible-navigator-26.9.0 \
  /nix/store/88mvnbkkxrdhw8mji6gagnj77d98j9m8-python3.14-ansible-builder-3.2.0 \
  /nix/store/44nilc5npnnb54m94k2qr330bdam0md6-python3.14-ansible-builder-3.2.0-dist \
  /nix/store/5grsbbdpimamahpm02ww6dmxai4i3m0s-python3.14-ansible-builder-3.2.0-dist \
  /nix/store/nnk20pxybxc7dnv9syrja7if1bnd9n7h-python3.13-ansible-builder-3.2.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lb91v15xb6yp5m3lr52y20q154r73zci-python3.14-ansible-builder-3.2.0 \
  /nix/store/jnw7w77pda88fw24pj8lqkxj1gp9nqpc-python3.13-ansible-builder-3.2.0-dist \
  /nix/store/8nr320s68ny4dprpppnbmbkyql1lvfna-python3.13-ansible-builder-3.2.0 \
  /nix/store/35v672ycd696dwjpqbr4a9s61ii1fkv2-ansible-navigator-26.9.0 \
  /nix/store/6wpknyvf5nhr6aqd59j8pblim96v4pvl-python3.14-ansible-builder-3.2.0 \
  /nix/store/dl7z9npa4ln87q65pkwjis322mwcpbfz-python3.14-ansible-builder-3.2.0-dist \
  /nix/store/sfwxjsvf5svylq3266qzwnkwjq8aaa3i-python3.14-ansible-builder-3.2.0-dist \
  /nix/store/jc124672bn9mvfayx19pfv4sw0rd38ab-ansible-navigator-26.9.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- ansible-builder
- python314Packages.ansible-builder
- python313Packages.ansible-builder
- ansible-navigator

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.ansible-builder
- ansible-builder
- python314Packages.ansible-builder
- ansible-navigator

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- ansible-builder
- ansible-navigator
- python313Packages.ansible-builder
- python314Packages.ansible-builder
