From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.akvcam: 1.4.0 -> 2.0.0
Date: Mon, 19 Oct 2026 07:00:54 +0000
Message-ID: <575733.c6261602055@nixpkgs.nixlore.dev>
In-Reply-To: <575733@nixpkgs.nixlore.dev>
References: <575733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575733#issuecomment-6261602055
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 575733`
Commit: [`3950f59f3cc8996218520046e63d51cd25588539`](https://github.com/NixOS/nixpkgs/commit/3950f59f3cc8996218520046e63d51cd25588539) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3950f59f3cc8996218520046e63d51cd25588539..pull/575733/head))
Merge: [`a470bf125e44b6274d7aa3101535c69320190392`](https://github.com/NixOS/nixpkgs/commit/a470bf125e44b6274d7aa3101535c69320190392)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39212777297/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/f1arm660l9gk6q3ngpg4vacd3sy6xgjc-akvcam-2.0.0 \
  /nix/store/azjx98apbghz8dn7lcxsiz9ggqwzi9qv-akvcam-2.0.0 \
  /nix/store/26pj8r5cvv0rjyqgpjal44h42nzp32da-akvcam-2.0.0 \
  /nix/store/5g4b1ibrrg5amirsaqa052ajzj24arwr-akvcam-2.0.0 \
  /nix/store/8vxvhqxpq0ayxpwpkq1dzv9smlivaddk-akvcam-2.0.0 \
  /nix/store/rkj65aq00qa1kac1pzqj9s8hwlkjwp7z-akvcam-2.0.0 \
  /nix/store/ci09f9dwkkgd107bw7042zxy5jykickp-akvcam-2.0.0 \
  /nix/store/his88hnflmmrgyzbag4k43dlr0cfmg1j-akvcam-2.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7vpvwpmx5bc6jn52vs8ksvr7k6swlzcr-akvcam-2.0.0 \
  /nix/store/abh6fw0zgwlqx7k7dmm6s4y8vyr3b3bc-akvcam-2.0.0 \
  /nix/store/6vjxyg1k593msscd70bg95nrpa9v96z3-akvcam-2.0.0 \
  /nix/store/m76xbl2z1yhqkrjvvnd0ncx86j5vxvh6-akvcam-2.0.0 \
  /nix/store/0fp8l6sps8xiiz4kvki5ascsq0x5bbgr-akvcam-2.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- linuxKernel.packages.linux_6_12.akvcam
- linuxKernel.packages.linux_6_1.akvcam
- linuxPackages.akvcam (linuxKernel.packages.linux_6_18.akvcam)
- linuxKernel.packages.linux_6_6.akvcam
- linuxPackages_latest.akvcam (linuxKernel.packages.linux_7_2.akvcam)
- linuxPackages_xanmod.akvcam (linuxKernel.packages.linux_xanmod.akvcam)
- linuxPackages_xanmod_latest.akvcam (linuxKernel.packages.linux_xanmod_latest.akvcam, linuxPackages_xanmod_stable.akvcam)
- linuxPackages_zen.akvcam (linuxKernel.packages.linux_zen.akvcam)

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- linuxPackages.akvcam (linuxKernel.packages.linux_6_18.akvcam)
- linuxKernel.packages.linux_6_1.akvcam
- linuxKernel.packages.linux_6_12.akvcam
- linuxKernel.packages.linux_6_6.akvcam
- linuxPackages_latest.akvcam (linuxKernel.packages.linux_7_2.akvcam)

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
