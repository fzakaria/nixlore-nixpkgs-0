From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.drumstick: 2.11.1 -> 2.11.2
Date: Fri, 06 Nov 2026 01:17:42 +0000
Message-ID: <583446.c6674022121@nixpkgs.nixlore.dev>
In-Reply-To: <583446@nixpkgs.nixlore.dev>
References: <583446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583446#issuecomment-6674022121
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 583446`
Commit: [`032330b4527fb76f05aa4ecbcd0502e8ac6dd8d5`](https://github.com/NixOS/nixpkgs/commit/032330b4527fb76f05aa4ecbcd0502e8ac6dd8d5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/032330b4527fb76f05aa4ecbcd0502e8ac6dd8d5..pull/583446/head))
Merge: [`09e25ef1f5b2959ff2070241ae25e52474330439`](https://github.com/NixOS/nixpkgs/commit/09e25ef1f5b2959ff2070241ae25e52474330439)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42142240711/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r2qbh0pjra20vq3rhsb3iw4sngxlqbsx-kmetronome-1.4.1 \
  /nix/store/0nd30xix4bwdd8zblp9w2w6jqflhmzdz-drumstick-2.11.2-dev \
  /nix/store/vkr25rl9j68fvcg9idhb8f9m5l4xvxj2-drumstick-2.11.2-dev \
  /nix/store/l8hh90yqk3hn1ykyj6yyx7kpnzyjywqn-drumstick-2.11.2-man \
  /nix/store/rp7mlhdj8qqzrps1w1id6jv4lhb55b7a-vmpk-0.9.2 \
  /nix/store/vqn7wbpjlzpicmcaxh8rljp0wjkcnydh-kmidimon-1.4.1 \
  /nix/store/34rar0nan3b0g0gagvpqlh29vgz4c3y1-drumstick-2.11.2-man \
  /nix/store/gvsbk0hzbh2w17r5x9wkh0rrxfmqlp7a-drumstick-2.11.2 \
  /nix/store/ld5hz2n5pn9wh5a1n7bgk17zrfzzr5j4-drumstick-2.11.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bi87mmrmr0yxgsr16s1f5r96b8hgpkbn-vmpk-0.9.2 \
  /nix/store/39s5r3h0kvkn077j5vamg0vpkdjhwyj0-drumstick-2.11.2 \
  /nix/store/vlhd0ammm3mylqpz0xx54hzdwrswq9cv-kmidimon-1.4.1 \
  /nix/store/bq5rv4lqadmklnbd1qsh87wvl18hgr3i-drumstick-2.11.2-dev \
  /nix/store/lq3r3lq5qj323ppyxiz10p81w48rdcc2-drumstick-2.11.2-man \
  /nix/store/0a4amxccpjhwhsgpb33sag9hn2r7j14g-drumstick-2.11.2-man \
  /nix/store/z62jf05i2qc5mjyllwf7zbdky7w6qj0g-kmetronome-1.4.1 \
  /nix/store/jjywwc2ngl1756c8vy81hsshbz863hlf-drumstick-2.11.2-dev \
  /nix/store/4ccjikni700qpns9r8b4bf1brgzqqg17-drumstick-2.11.2
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- kdePackages.drumstick (qt6Packages.drumstick)
- kmetronome
- vmpk
- libsForQt5.drumstick
- kmidimon

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- kdePackages.drumstick (qt6Packages.drumstick)
- kmidimon
- vmpk
- kmetronome
- libsForQt5.drumstick
