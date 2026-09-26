From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammars.tree-sitter-sshclientconfig: 2026.8.27 -> 2026.9.24
Date: Sat, 26 Sep 2026 12:03:45 +0000
Message-ID: <560758.c5846106635@nixpkgs.nixlore.dev>
In-Reply-To: <560758@nixpkgs.nixlore.dev>
References: <560758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560758#issuecomment-5846106635
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`05be241`](https://github.com/Defelo/nixpkgs-review-gha/commit/05be2410ba6775b612fe733127703ec71b3b3425))

Command: `nixpkgs-review pr 560758`
Commit: [`662b53cb935d79f66c3474349c97532994ca4641`](https://github.com/NixOS/nixpkgs/commit/662b53cb935d79f66c3474349c97532994ca4641) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/662b53cb935d79f66c3474349c97532994ca4641..pull/560758/head))
Merge: [`66bc7a1af586712812677276d786e3e69253a250`](https://github.com/NixOS/nixpkgs/commit/66bc7a1af586712812677276d786e3e69253a250)

Logs: https://github.com/aciceri/nixpkgs-review-gha/actions/runs/36240201294/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/fv70ynw35gw53rbi2dqwrgvjggg34x02-evil-helix-20250915 \
  /nix/store/vmf2962j33awc4pcfv94av2yvbg57czb-tree-sitter-sshclientconfig-2026.9.17 \
  /nix/store/1jwdrv4zw32p0avrmlkdl5w5fclidscb-helix-25.07.1 \
  /nix/store/29s4d94i5xbfqqhnnlfnvnd32iy0i63j-steelix-0-unstable-2026-05-21 \
  /nix/store/jmgv34j9hj55sk73alx5zh674na75gkm-diffsitter-0.8.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/47ns580bdqxin4gsh3fwy92la7y0hv57-tree-sitter-sshclientconfig-2026.9.17 \
  /nix/store/rqmfhxbgx29cl1b35b9vbgmwdp5rb8kq-steelix-0-unstable-2026-05-21 \
  /nix/store/4r4p2l1gd4a49yr1xq5n7vy5ibgrhjq2-diffsitter-0.8.4 \
  /nix/store/6hs7ixc69rlv79nrvsqq4rgjd31v8w0d-evil-helix-20250915 \
  /nix/store/81ji2dkzp6mjm8cwr5kn3qqddvmyi0n4-helix-25.07.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/cwnay2hl3mpg6pi0yfj78j08adc4b88z-helix-25.07.1 \
  /nix/store/szkslajfi15wj63rygqmgxkyja13fp58-steelix-0-unstable-2026-05-21 \
  /nix/store/j7jm0kryr5237b0im3m0ybshar2585fy-evil-helix-20250915 \
  /nix/store/2gyqb98qfj1g1mlw2j7a6mqv00v4rb30-diffsitter-0.8.4 \
  /nix/store/a53vi02wx79qh6v1kakx3sbbxmn6ndbi-tree-sitter-sshclientconfig-2026.9.17
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- diffsitter
- evil-helix
- tree-sitter-grammars.tree-sitter-sshclientconfig
- helix
- steelix

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- evil-helix
- diffsitter
- tree-sitter-grammars.tree-sitter-sshclientconfig
- helix
- steelix

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 5 packages built:

- diffsitter
- evil-helix
- helix
- steelix
- tree-sitter-grammars.tree-sitter-sshclientconfig
