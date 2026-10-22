From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meshoptimizer: 1.2 -> 1.3
Date: Thu, 22 Oct 2026 08:08:51 +0000
Message-ID: <569000.c6335957328@nixpkgs.nixlore.dev>
In-Reply-To: <569000@nixpkgs.nixlore.dev>
References: <569000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569000#issuecomment-6335957328
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 569000`
Commit: [`3e798bb5a5019e726e4b0604f2151d4f7299cde1`](https://github.com/NixOS/nixpkgs/commit/3e798bb5a5019e726e4b0604f2151d4f7299cde1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3e798bb5a5019e726e4b0604f2151d4f7299cde1..pull/569000/head))
Merge: [`b64451bcb0cee0c8505a632f32e42b9c6df0ff5d`](https://github.com/NixOS/nixpkgs/commit/b64451bcb0cee0c8505a632f32e42b9c6df0ff5d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39628995769/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/54axb03dvr9ny8nqb0n0hrjsz05hwjdd-blendfarm-1.1.6 \
  /nix/store/67vlifrq0fql8i5rffz3d3v6s7bspzhm-blender-5.2.2 \
  /nix/store/yyfzi36ckgp5x78hqgl4ilnaqpa3nlmj-meshoptimizer-1.3-dev \
  /nix/store/qqz8wa5cjfrin27vnjl7338cdvlr5ry6-meshoptimizer-1.3 \
  /nix/store/wjqj473yq6s7pmcj9j6fg3azs0zdmfpg-meshoptimizer-1.3-bin
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mz5w9sizxqs1f2akd34c5qhjqvi9m4im-blender-5.2.2 \
  /nix/store/6pz26ns3qlvdz89jkc701j1zk0jjjqc2-meshoptimizer-1.3-dev \
  /nix/store/1yhgqcxhsk09dyn2hnrv0syzryayz78r-meshoptimizer-1.3 \
  /nix/store/k31r8hdxpzw03vnzgfnzb9js23g8x45l-blendfarm-1.1.6 \
  /nix/store/4zd3fsm7w7il63vzl40av5kp9cz5bq66-meshoptimizer-1.3-bin
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zv4mpkc8ywb28dwpaid28dbkb6yqv94a-meshoptimizer-1.3-dev \
  /nix/store/hb3vpk8z621jqsk7sg5b0hddmy6ngazw-meshoptimizer-1.3-bin \
  /nix/store/gc3vhhswy6r9z4ndqqsikjby9l0p2nhc-meshoptimizer-1.3 \
  /nix/store/vsrg8spzac7yl993sjkxyj2f27mv6wgq-blender-5.2.2
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- blender-oneapi
- empty-epsilon

  :white_check_mark: 3 packages built:

- meshoptimizer
- blender
- blendfarm

---
### `aarch64-linux`

  :x: 1 package failed to build:

- empty-epsilon

  :white_check_mark: 3 packages built:

- meshoptimizer
- blender
- blendfarm

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- blender
- meshoptimizer
