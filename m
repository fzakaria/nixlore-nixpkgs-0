From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.google-cloud-spanner: 3.58.0 -> 3.63.0
Date: Fri, 06 Mar 2026 02:35:41 +0000
Message-ID: <481551.c4009155497@nixpkgs.nixlore.dev>
In-Reply-To: <481551@nixpkgs.nixlore.dev>
References: <481551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481551#issuecomment-4009155497
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 481551`
Commit: [`12fc8f53c7f2afe5a1d2304f4715d8c1463e8bb7`](https://github.com/NixOS/nixpkgs/commit/12fc8f53c7f2afe5a1d2304f4715d8c1463e8bb7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/12fc8f53c7f2afe5a1d2304f4715d8c1463e8bb7..pull/481551/head))
Merge: [`7488d2523a326007dcc6db8857b9f9c84329c01c`](https://github.com/NixOS/nixpkgs/commit/7488d2523a326007dcc6db8857b9f9c84329c01c)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/22746284245

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-481551-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/42ggwah8vwvciinfc92acz9b59i9may2-python3.13-google-cloud-spanner-3.63.0 \
  /nix/store/7xr5x24n8xwafm3vr194i1lh9816jlli-python3.13-google-cloud-spanner-3.63.0-dist \
  /nix/store/ivmpg1114cjw6qi5s6qc5fy4nkpd2xq2-python3.13-opentelemetry-resourcedetector-gcp-1.11.0a0 \
  /nix/store/wvavbqdsgrp9m36mk2mqabcvrz9584hp-python3.13-opentelemetry-resourcedetector-gcp-1.11.0a0-dist \
  /nix/store/iaf08ccr3z1w78jbisika73f8573h8ly-python3.14-google-cloud-spanner-3.63.0 \
  /nix/store/hs2vwwkqslnwwil6dhhg6llj4ncsm94z-python3.14-google-cloud-spanner-3.63.0-dist \
  /nix/store/ns7a0i01hpbvcv0mqblfiifyb2dazc7k-python3.14-opentelemetry-resourcedetector-gcp-1.11.0a0 \
  /nix/store/a6093hqhpykqs4gygyxa8p3km9am0mdf-python3.14-opentelemetry-resourcedetector-gcp-1.11.0a0-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-481551-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/8kxmvs00jfnbcf6hid6plr85bymm89dl-python3.13-google-cloud-spanner-3.63.0 \
  /nix/store/910v5jpkgz2x7rccq00jlxaxlyi6vark-python3.13-google-cloud-spanner-3.63.0-dist \
  /nix/store/j41idyikcj3dqzxza0kdv1jnnkjh8kyk-python3.13-opentelemetry-resourcedetector-gcp-1.11.0a0 \
  /nix/store/yzmmla1p2lnkk94vnlrsdm14wna8w54w-python3.13-opentelemetry-resourcedetector-gcp-1.11.0a0-dist \
  /nix/store/2m2iw23wcq24yjcamxm5hhm0d42f87qa-python3.14-google-cloud-spanner-3.63.0 \
  /nix/store/nzdxhz1jgipcb6wvni5vmj417bkf1az6-python3.14-google-cloud-spanner-3.63.0-dist \
  /nix/store/w2gh4wqsbyknd9pfg10q3m4b3qbsgv0w-python3.14-opentelemetry-resourcedetector-gcp-1.11.0a0 \
  /nix/store/6781jxfx6l6i9wz9l9hirkb9lg6jmf8k-python3.14-opentelemetry-resourcedetector-gcp-1.11.0a0-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-481551-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/v2qisg0i6hg2w189y1fc5q1bcfxbca3w-python3.13-google-cloud-spanner-3.63.0 \
  /nix/store/nc7yayksp21kzvslqn5hg2jfpilpi81x-python3.13-google-cloud-spanner-3.63.0-dist \
  /nix/store/qdfblyv7pvx9j4bdjsyprlh5hs8ij92w-python3.13-opentelemetry-resourcedetector-gcp-1.11.0a0 \
  /nix/store/a5c8wn8cw16l4rnd96lix16z3z1afn4j-python3.13-opentelemetry-resourcedetector-gcp-1.11.0a0-dist \
  /nix/store/rcf8hhf2xj723pgbb4a0asb5bp1lmi92-python3.14-google-cloud-spanner-3.63.0 \
  /nix/store/0s3r1kxqshjr25wz5zr84z846mmjsp2y-python3.14-google-cloud-spanner-3.63.0-dist \
  /nix/store/whgszqrg0x7mbr3hhchpxryjh8iqvja2-python3.14-opentelemetry-resourcedetector-gcp-1.11.0a0 \
  /nix/store/4rgv8apxjp7r841ljw6c2pg4ssnasb47-python3.14-opentelemetry-resourcedetector-gcp-1.11.0a0-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-481551-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/q1ni5h23pijrgmwwygksh8j601lfsy46-python3.13-google-cloud-spanner-3.63.0 \
  /nix/store/3l2h3snhs9a0ik0y7rmna4kcb598qrxr-python3.13-google-cloud-spanner-3.63.0-dist \
  /nix/store/gq40w1a3ijkb4avf3h911vjyf2ysqhlz-python3.13-opentelemetry-resourcedetector-gcp-1.11.0a0 \
  /nix/store/v4z5j5y9waw57i00ydcpvnd5ns2iiqmk-python3.13-opentelemetry-resourcedetector-gcp-1.11.0a0-dist \
  /nix/store/jz08726wjzdzcgwa0af7af7hw62zb66l-python3.14-google-cloud-spanner-3.63.0 \
  /nix/store/h2ad5d58myanvmqsxa0nhvic5psrzjnp-python3.14-google-cloud-spanner-3.63.0-dist \
  /nix/store/cq0266masa45h3bvgdqa8xsb2sq5h544-python3.14-opentelemetry-resourcedetector-gcp-1.11.0a0 \
  /nix/store/5q45bck89352icy4qb687np7a0l23rgd-python3.14-opentelemetry-resourcedetector-gcp-1.11.0a0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- python313Packages.google-cloud-spanner
- python313Packages.google-cloud-spanner.dist
- python313Packages.opentelemetry-resourcedetector-gcp
- python313Packages.opentelemetry-resourcedetector-gcp.dist
- python314Packages.google-cloud-spanner
- python314Packages.google-cloud-spanner.dist
- python314Packages.opentelemetry-resourcedetector-gcp
- python314Packages.opentelemetry-resourcedetector-gcp.dist

---
### `aarch64-linux`

  :white_check_mark: 8 packages built:

- python313Packages.google-cloud-spanner
- python313Packages.google-cloud-spanner.dist
- python313Packages.opentelemetry-resourcedetector-gcp
- python313Packages.opentelemetry-resourcedetector-gcp.dist
- python314Packages.google-cloud-spanner
- python314Packages.google-cloud-spanner.dist
- python314Packages.opentelemetry-resourcedetector-gcp
- python314Packages.opentelemetry-resourcedetector-gcp.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 8 packages built:

- python313Packages.google-cloud-spanner
- python313Packages.google-cloud-spanner.dist
- python313Packages.opentelemetry-resourcedetector-gcp
- python313Packages.opentelemetry-resourcedetector-gcp.dist
- python314Packages.google-cloud-spanner
- python314Packages.google-cloud-spanner.dist
- python314Packages.opentelemetry-resourcedetector-gcp
- python314Packages.opentelemetry-resourcedetector-gcp.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 8 packages built:

- python313Packages.google-cloud-spanner
- python313Packages.google-cloud-spanner.dist
- python313Packages.opentelemetry-resourcedetector-gcp
- python313Packages.opentelemetry-resourcedetector-gcp.dist
- python314Packages.google-cloud-spanner
- python314Packages.google-cloud-spanner.dist
- python314Packages.opentelemetry-resourcedetector-gcp
- python314Packages.opentelemetry-resourcedetector-gcp.dist
