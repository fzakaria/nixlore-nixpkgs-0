From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammars.tree-sitter-cmake: 0.7.5 -> 0.7.6
Date: Tue, 03 Nov 2026 10:14:00 +0000
Message-ID: <581401.c6600893305@nixpkgs.nixlore.dev>
In-Reply-To: <581401@nixpkgs.nixlore.dev>
References: <581401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581401#issuecomment-6600893305
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 581401`
Commit: [`472329435532d1651ec5fa72a9075dac4fc80d50`](https://github.com/NixOS/nixpkgs/commit/472329435532d1651ec5fa72a9075dac4fc80d50) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/472329435532d1651ec5fa72a9075dac4fc80d50..pull/581401/head))
Merge: [`973f9c6b8621858b5bc5b4486ad935a56f4d50cb`](https://github.com/NixOS/nixpkgs/commit/973f9c6b8621858b5bc5b4486ad935a56f4d50cb)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41613757820/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r5qrbvzp9iwzzaclslsfs0z47k6qzriv-python3.14-tree-sitter-cmake-0.7.6-dist \
  /nix/store/2g05mrgncvgwsjgp2mia6dwc9h0lg4i6-diffsitter-0.8.4 \
  /nix/store/bqpv1rlj51752rfx6xj7kqcwky717w0i-steelix-0-unstable-2026-10-22 \
  /nix/store/ndhx9sia6bag35ii527qaj1g4nyxyzb8-python3.13-tree-sitter-cmake-0.7.6-dist \
  /nix/store/80999sg3czz58816rhfc8v43dcwn2hrz-evil-helix-20250915 \
  /nix/store/5ba8hsvxnrxw418345a23fwpn40yvzp6-python3.14-tree-sitter-cmake-0.7.6 \
  /nix/store/k0xjfnqiwcl50z7c1f4359ak5p8dgxvc-helix-25.07.1 \
  /nix/store/5yjn7mvzjb550kwnqj0kmsi3wql8sxcc-python3.13-tree-sitter-cmake-0.7.6 \
  /nix/store/0haracssbvm0z8mp1yjqqm68jasngm70-tree-sitter-cmake-0.7.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6ifhvnjrv403mv9ilg3ip2s7lymm1qnw-tree-sitter-cmake-0.7.6 \
  /nix/store/p0fb9cyibxsh93kzw0xxdm19pbl6dcyx-steelix-0-unstable-2026-10-22 \
  /nix/store/5mlxxnd1a3l34rzpsgflsxczsw2jx8h5-python3.14-tree-sitter-cmake-0.7.6-dist \
  /nix/store/kg7d98vdr1i6b0n1cmx2lh0qqabfs34b-evil-helix-20250915 \
  /nix/store/r0lvffamrblnfc0sfzrw5z4sj8yhabkw-python3.14-tree-sitter-cmake-0.7.6 \
  /nix/store/cck7cvkd9bcpr9ph01rqdjyqr1m3srvp-helix-25.07.1 \
  /nix/store/f5grp5m47lx8svgg6ih4hw6m0pr2jd6n-python3.13-tree-sitter-cmake-0.7.6-dist \
  /nix/store/sn5nypyrncw76mn66h4kzj6rbll8yadq-python3.13-tree-sitter-cmake-0.7.6 \
  /nix/store/npbvrim2jhiy1nbqwfnsv47czvlm230i-diffsitter-0.8.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jdrswcgq3z8dqblirm4sz4kmmzvclikp-helix-25.07.1 \
  /nix/store/niyi2jln75rjl7pscbsamp5mxkcwk02i-steelix-0-unstable-2026-10-22 \
  /nix/store/279igiz9317dn92ss0abn3pgm89hcf33-evil-helix-20250915 \
  /nix/store/4h3n5vrp949qkgghnyqjn7813rpx97l4-python3.13-tree-sitter-cmake-0.7.6-dist \
  /nix/store/8vs7j5x0lwzr68w75fbbzafkxdy4hv63-diffsitter-0.8.4 \
  /nix/store/zwfz3yjc63iasdd5b6b06h95hvzpik1h-python3.14-tree-sitter-cmake-0.7.6 \
  /nix/store/j10kmjx44i0yjr7id880f8ld7v33j9rq-python3.13-tree-sitter-cmake-0.7.6 \
  /nix/store/hwf164cr3d9v9s9s5x2dil3506nnjk6f-tree-sitter-cmake-0.7.6 \
  /nix/store/gh63rvdq8lipc6b4111q0bc51d7h3kqg-python3.14-tree-sitter-cmake-0.7.6-dist
```
---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- diffsitter
- evil-helix
- helix
- steelix
- tree-sitter-grammars.tree-sitter-cmake
- python314Packages.tree-sitter-grammars.tree-sitter-cmake
- python313Packages.tree-sitter-grammars.tree-sitter-cmake

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- evil-helix
- helix
- diffsitter
- steelix
- tree-sitter-grammars.tree-sitter-cmake
- python314Packages.tree-sitter-grammars.tree-sitter-cmake
- python313Packages.tree-sitter-grammars.tree-sitter-cmake

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 7 packages built:

- diffsitter
- evil-helix
- helix
- python313Packages.tree-sitter-grammars.tree-sitter-cmake
- python314Packages.tree-sitter-grammars.tree-sitter-cmake
- steelix
- tree-sitter-grammars.tree-sitter-cmake
