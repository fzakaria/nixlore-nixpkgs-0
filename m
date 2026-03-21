From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.uqbar: disable failing tests
Date: Sat, 21 Mar 2026 02:52:19 +0000
Message-ID: <499403.c4101935401@nixpkgs.nixlore.dev>
In-Reply-To: <499403@nixpkgs.nixlore.dev>
References: <499403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499403#issuecomment-4101935401
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 499403`
Commit: [`74be91be3f04bafb0c09d923d475f4bac7a01092`](https://github.com/NixOS/nixpkgs/commit/74be91be3f04bafb0c09d923d475f4bac7a01092) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/74be91be3f04bafb0c09d923d475f4bac7a01092..pull/499403/head))
Merge: [`608ffc637fbec68277c52b7a08657ab44e97f841`](https://github.com/NixOS/nixpkgs/commit/608ffc637fbec68277c52b7a08657ab44e97f841)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/23370340278

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-499403-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/jk4wqyys831p6lzw6g8qzk2xix1bxzkj-python3.13-uqbar-0.9.6 \
  /nix/store/19wcjfr7gjnxcj9v3100qwb9pl6g3c61-python3.13-uqbar-0.9.6-dist \
  /nix/store/88x95n07c4b3zc6yc5ayjqi5kdpc3v0k-python3.14-uqbar-0.9.6 \
  /nix/store/npmc3bzm3k3s75mfzdbw47y1qfxgdpfp-python3.14-uqbar-0.9.6-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-499403-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/jmvwhg2078y1c0bjh4473jwbgbfksv47-python3.13-uqbar-0.9.6 \
  /nix/store/h9k9kg8nf83vjbg0gcjwfb3gqyqbdz9j-python3.13-uqbar-0.9.6-dist \
  /nix/store/fhcc5nm5cxqz2wnn75jnawig819rjd6g-python3.14-uqbar-0.9.6 \
  /nix/store/mx4rgw5q03x9dwcxximmgkxxjn76dgvh-python3.14-uqbar-0.9.6-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-499403-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/zrz2f9ndp3204f4gyj4l945q0cqw8dib-python3.13-uqbar-0.9.6 \
  /nix/store/1xxmzn8hhbv7i4w2qllbbp1qhqghizqq-python3.13-uqbar-0.9.6-dist \
  /nix/store/sr68x89bydvliya5wz0k35y3mm18rsj4-python3.14-uqbar-0.9.6 \
  /nix/store/4zrmbl2ch9j0bpfpq1dxpld187n5zkcv-python3.14-uqbar-0.9.6-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-499403-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/c4dy3jsv5lc8s63pqylbxhcb4kcrfdj2-python3.13-uqbar-0.9.6 \
  /nix/store/kkbimiqd4430lrbcsmwd8i0cbqrgn8hd-python3.13-uqbar-0.9.6-dist \
  /nix/store/h8ij999w77hcdbj0kp5mf8hckk5f7s1i-python3.14-uqbar-0.9.6 \
  /nix/store/1csm6ybcc0w2r7imzi7rks6cg2dc5969-python3.14-uqbar-0.9.6-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.uqbar
- python313Packages.uqbar.dist
- python314Packages.uqbar
- python314Packages.uqbar.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.uqbar
- python313Packages.uqbar.dist
- python314Packages.uqbar
- python314Packages.uqbar.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.uqbar
- python313Packages.uqbar.dist
- python314Packages.uqbar
- python314Packages.uqbar.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.uqbar
- python313Packages.uqbar.dist
- python314Packages.uqbar
- python314Packages.uqbar.dist
