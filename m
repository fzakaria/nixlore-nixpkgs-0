From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcpr: 1.15.0 -> 1.15.1
Date: Sun, 25 Oct 2026 12:41:56 +0000
Message-ID: <578219.c6397771024@nixpkgs.nixlore.dev>
In-Reply-To: <578219@nixpkgs.nixlore.dev>
References: <578219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578219#issuecomment-6397771024
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 578219`
Commit: [`bcdc26f4e31f45cc4d5ae96c7d5509e52b087990`](https://github.com/NixOS/nixpkgs/commit/bcdc26f4e31f45cc4d5ae96c7d5509e52b087990) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bcdc26f4e31f45cc4d5ae96c7d5509e52b087990..pull/578219/head))
Merge: [`6f53193fc76d7a41685257cee332bfbaab531bde`](https://github.com/NixOS/nixpkgs/commit/6f53193fc76d7a41685257cee332bfbaab531bde)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40178628354/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4hm67zlnml7b0zk64mxzar76hhhginpp-influxdb-cxx-0.8.1 \
  /nix/store/s4j9wjxy7iag3lpvhlq1mx02jw40vrmp-appimageupdate-2.0.0-alpha-1-20251018 \
  /nix/store/lkw9a2cs1jwl45nk14fk4bv644hz8ich-zsync2-2.0.0-alpha-1-20250926 \
  /nix/store/gs3fgb2nhqnsgnsc5vgndqn5427wfmwg-libnick-2025.10.0 \
  /nix/store/1h1dxpl1ww45a19jpm4a8r8nc23grcw5-appimageupdate-2.0.0-alpha-1-20251018 \
  /nix/store/n0xnw01z3mv1y662xdjw2l0y280wgx3i-libcpr-1.15.1 \
  /nix/store/mq5djp9frnwb4d7msrx7nd8hdzwb8a49-unnamed-sdvx-clone-0.6.0-unstable-2025-07-31 \
  /nix/store/4lbxchad8mkp5rc1m3c9jwbiaz451i05-parabolic-2025.11.1 \
  /nix/store/rj3jmsv7bv4myy7kfaa655md176hvn3w-maa-cli-0.7.7 \
  /nix/store/ar81sfb93qpvpnsaa2l05cqq69xa5fsg-limo-1.2.2 \
  /nix/store/hh3pj46dgmf4q3bxchknqzw97yws77ry-maa-assistant-arknights-5.24.2 \
  /nix/store/rsjpl24b8rkky7gxdmlgpcqr90xib2fi-supercell-wx-0.6.1 \
  /nix/store/39blq14zhcmyz38i9w3lg9h9hyf7wml4-libcpr-1.15.1-dev
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qv3gsrckvlra92qzi1b0zmqwqzw99vyw-libcpr-1.15.1-dev \
  /nix/store/z5rzvxbghgjwkwjlngsik00pzg6wz95y-zsync2-2.0.0-alpha-1-20250926 \
  /nix/store/jhnad8f7kz69rphr5xiwijapy3radyzv-libcpr-1.15.1 \
  /nix/store/pjqbrgkdfsv4g7skqx14is5ni3ixhp2w-appimageupdate-2.0.0-alpha-1-20251018 \
  /nix/store/qhcnna3hak3f5r66nlcipnqj0xm2w683-supercell-wx-0.6.1 \
  /nix/store/ps3y3fy4wz6zibcvz8lsdhvkfrgyaixj-libnick-2025.10.0 \
  /nix/store/rampa4d8l487nmq47w1a47zcd1svglg8-unnamed-sdvx-clone-0.6.0-unstable-2025-07-31 \
  /nix/store/il9akgi32n57h2jcw8x23bzhdiargp7p-parabolic-2025.11.1 \
  /nix/store/4kmda1rb86h7d6z9vlb789mrflf8zpc4-appimageupdate-2.0.0-alpha-1-20251018 \
  /nix/store/i3znzqnvxfm66y3ms73kiwlz74lcl8d3-maa-cli-0.7.7 \
  /nix/store/ylr7ckczak3j0bwvdbq0fd3lplzrbyr8-limo-1.2.2 \
  /nix/store/lpxqc0w055rjx3p5c9vj4s4m1x8zl7hn-maa-assistant-arknights-5.24.2 \
  /nix/store/8lr82yx4skqv692xmsxdmsp3fyjysc4g-influxdb-cxx-0.8.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dw7i7s5bzj9ngmxmcd9ffamgmsjm2m70-influxdb-cxx-0.8.1 \
  /nix/store/5506x385aiwli3x740gp78k2x961qicp-libnick-2025.10.0 \
  /nix/store/9mnk3j4c38670984zgvqd58m16n6idfn-libcpr-1.15.1-dev \
  /nix/store/8sgmqjy79y2kzra42qi828zvi0r1k873-libcpr-1.15.1
```
---
### `x86_64-linux`

  :white_check_mark: 12 packages built:

- influxdb-cxx
- libcpr
- libnick
- limo
- appimageupdate
- appimageupdate-qt
- maa-assistant-arknights
- maa-cli
- unnamed-sdvx-clone
- zsync2
- parabolic
- supercell-wx

---
### `aarch64-linux`

  :white_check_mark: 12 packages built:

- influxdb-cxx
- libcpr
- libnick
- limo
- appimageupdate
- appimageupdate-qt
- maa-assistant-arknights
- maa-cli
- unnamed-sdvx-clone
- zsync2
- parabolic
- supercell-wx

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- maa-assistant-arknights
- maa-cli

  :white_check_mark: 3 packages built:

- influxdb-cxx
- libcpr
- libnick
