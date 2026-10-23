From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.teslemetry-stream: 1.2.0 -> 1.3.0
Date: Fri, 23 Oct 2026 11:30:10 +0000
Message-ID: <552920.c6363867022@nixpkgs.nixlore.dev>
In-Reply-To: <552920@nixpkgs.nixlore.dev>
References: <552920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552920#issuecomment-6363867022
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 552920`
Commit: [`d40c398be2375a9b8f4d6095c495c3e197f858c1`](https://github.com/NixOS/nixpkgs/commit/d40c398be2375a9b8f4d6095c495c3e197f858c1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d40c398be2375a9b8f4d6095c495c3e197f858c1..pull/552920/head))
Merge: [`544c60c2a8acb9ad542fc1ec8644c66811bbc5f3`](https://github.com/NixOS/nixpkgs/commit/544c60c2a8acb9ad542fc1ec8644c66811bbc5f3)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39944096409/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p6jbd5sigmbqn3cb52yy3lmccgxriy5k-python3.13-teslemetry-stream-1.3.0 \
  /nix/store/qmg81k93x2sn29alnsnrxvisml8p3xn2-python3.14-teslemetry-stream-1.3.0-dist \
  /nix/store/sbmy0ky4wbrmx4hq30ak6g46mjzfiq6q-python3.14-teslemetry-stream-1.3.0 \
  /nix/store/lb1n00aikd2a3a4l2iwmzsj877mzf1cz-python3.13-teslemetry-stream-1.3.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k6sckhwwlw2i6h9y2d4iscx5f4fm7gld-python3.14-teslemetry-stream-1.3.0-dist \
  /nix/store/h4c3m3grklafd95yfvq29j6brihnn7l5-python3.13-teslemetry-stream-1.3.0-dist \
  /nix/store/gmks3pqd4b4zxhbcjcjjnmq8g579p5r2-python3.13-teslemetry-stream-1.3.0 \
  /nix/store/hdj8pqs48f8s1naj53pq059v647xsgvv-python3.14-teslemetry-stream-1.3.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i6vq58nplxg5w8yn3r9iwgqw9w24khc1-python3.14-teslemetry-stream-1.3.0 \
  /nix/store/hy9dhyvs5vr1yj4ywqmglfsnv1c5w8z3-python3.13-teslemetry-stream-1.3.0 \
  /nix/store/12d4wvs3bvh2zinm8pz5hfqbrccpzwlz-python3.14-teslemetry-stream-1.3.0-dist \
  /nix/store/kb2agw8i57xzp0cryy9crhfi0dsp8qih-python3.13-teslemetry-stream-1.3.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.teslemetry-stream
- python314Packages.teslemetry-stream

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.teslemetry-stream
- python313Packages.teslemetry-stream

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.teslemetry-stream
- python314Packages.teslemetry-stream
