From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammars.tree-sitter-kdl: 1.1.0 -> 2.0.0
Date: Thu, 22 Oct 2026 22:50:13 +0000
Message-ID: <561550.c6353041276@nixpkgs.nixlore.dev>
In-Reply-To: <561550@nixpkgs.nixlore.dev>
References: <561550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561550#issuecomment-6353041276
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 561550`
Commit: [`5dd19e48d8c7789d1ab7fc1cb8e7577b4cc1f649`](https://github.com/NixOS/nixpkgs/commit/5dd19e48d8c7789d1ab7fc1cb8e7577b4cc1f649) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5dd19e48d8c7789d1ab7fc1cb8e7577b4cc1f649..pull/561550/head))
Merge: [`1d694e8852c875c57164da1d150c0929ac10da83`](https://github.com/NixOS/nixpkgs/commit/1d694e8852c875c57164da1d150c0929ac10da83)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39859750090/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vvdbzxly1wpbh1b05q4m3fkn8446sx14-evil-helix-20250915 \
  /nix/store/n4a9ir7djvskpw7qv0sz5m4l9kz4p0mq-helix-25.07.1 \
  /nix/store/wjabyaw33nk59w97w3vpsmlpxmhpp1r4-python3.13-tree-sitter-kdl-2.0.0-dist \
  /nix/store/srs2jcnm20wdfh4s68kc7lz8gp1034pi-tree-sitter-kdl-2.0.0 \
  /nix/store/xgfpzlx68zfz6a47khv1zpa4iv51ksax-python3.13-tree-sitter-kdl-2.0.0 \
  /nix/store/mmcz2xf94k6qifc9n3nkigls8fhzkrnj-python3.14-tree-sitter-kdl-2.0.0-dist \
  /nix/store/p9lsv01mzb8nqkdw39jnzy4rhv8fc5sh-steelix-0-unstable-2026-10-18 \
  /nix/store/l78q0qah2gjqcrx3kz3j8lmmxfis1b6x-diffsitter-0.8.4 \
  /nix/store/dy77xw5ybiwrc55jjmzd1wxwlpccnnb0-python3.14-tree-sitter-kdl-2.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wf8p4hmqasxk1lyhdplm5p4v8alrjcfa-tree-sitter-kdl-2.0.0 \
  /nix/store/iai16l45sppz9mh0j4vryjydb8bhhh7h-python3.13-tree-sitter-kdl-2.0.0-dist \
  /nix/store/mmi963dagdds75pqk74mn5yyg1apv9qc-python3.13-tree-sitter-kdl-2.0.0 \
  /nix/store/l9dmjc8abycbzcsv2y5rkpi4yc6sg8gi-python3.14-tree-sitter-kdl-2.0.0-dist \
  /nix/store/b7kpixlcqkp4d2alkxy45xk260c5w8qk-steelix-0-unstable-2026-10-18 \
  /nix/store/w96i3a8dfvwn6fdp7nc8cxmmii5vw1nd-diffsitter-0.8.4 \
  /nix/store/dqslq96z748k7cd394zdfvzlrba0mg5m-evil-helix-20250915 \
  /nix/store/snrmbz62dbhrmh5iia0mw1v9vz65bjch-helix-25.07.1 \
  /nix/store/p8vkqhqqip52jnazmqwga73r8yshn5sn-python3.14-tree-sitter-kdl-2.0.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p7j9qjws1axara5p0zrjsc6phshfp7fy-python3.13-tree-sitter-kdl-2.0.0 \
  /nix/store/ffrf1gay9rrj4x53jf90xvag6k7y39r1-tree-sitter-kdl-2.0.0 \
  /nix/store/rg17b0la88n6c5b1qj0h7g6pi74rs98h-helix-25.07.1 \
  /nix/store/2y8a77nrfjg2s0zwsz43igqbp53mc211-steelix-0-unstable-2026-10-18 \
  /nix/store/6bmk7q00ny8cbhx8bjz7l8pph3lk0gi4-evil-helix-20250915 \
  /nix/store/ylrsbfsif1i3f1kgx9pr4sjfhlrys5ph-diffsitter-0.8.4 \
  /nix/store/cvrwrqli28d6rbphwgypg50i5yg33i01-python3.14-tree-sitter-kdl-2.0.0 \
  /nix/store/dl8q1v61zmhgp0s61vbvhy64j15329rx-python3.13-tree-sitter-kdl-2.0.0-dist \
  /nix/store/c704smcwvggwscx9508j3qdm12dw85cq-python3.14-tree-sitter-kdl-2.0.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- helix
- evil-helix
- diffsitter
- steelix
- tree-sitter-grammars.tree-sitter-kdl
- python314Packages.tree-sitter-grammars.tree-sitter-kdl
- python313Packages.tree-sitter-grammars.tree-sitter-kdl

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- evil-helix
- helix
- diffsitter
- steelix
- tree-sitter-grammars.tree-sitter-kdl
- python313Packages.tree-sitter-grammars.tree-sitter-kdl
- python314Packages.tree-sitter-grammars.tree-sitter-kdl

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 7 packages built:

- diffsitter
- evil-helix
- helix
- python313Packages.tree-sitter-grammars.tree-sitter-kdl
- python314Packages.tree-sitter-grammars.tree-sitter-kdl
- steelix
- tree-sitter-grammars.tree-sitter-kdl
