From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.kaldi-native-fbank: 1.22.3 -> 1.22.4
Date: Fri, 30 Oct 2026 17:09:57 +0000
Message-ID: <578196.c6528706560@nixpkgs.nixlore.dev>
In-Reply-To: <578196@nixpkgs.nixlore.dev>
References: <578196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578196#issuecomment-6528706560
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 578196`
Commit: [`7213195c21766f272c3863e8b61c9245c07ec6bf`](https://github.com/NixOS/nixpkgs/commit/7213195c21766f272c3863e8b61c9245c07ec6bf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7213195c21766f272c3863e8b61c9245c07ec6bf..pull/578196/head))
Merge: [`a0379ef9de1a1f7ba9a95c430cc89c5eb8ea5ef7`](https://github.com/NixOS/nixpkgs/commit/a0379ef9de1a1f7ba9a95c430cc89c5eb8ea5ef7)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41064120909/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/igmld1mnffj1pw1r79886ihlvcx77kp2-python3.13-kserve-0.21.0 \
  /nix/store/213ky2jzjpi9wnqpq16r92yr2v8vy22k-python3.13-kaldi-native-fbank-1.22.4 \
  /nix/store/gq1ip1ja5n9d024qa43n1r5ngh5wlzwg-python3.13-vllm-0.32.0 \
  /nix/store/qcw7q2mkppr1vw5kask7amqdzx2vpw0z-python3.13-vllm-0.32.0-dist \
  /nix/store/xwkzvxqk17qy2jscfhf3msa4yym5lzdw-python3.13-kaldi-native-fbank-1.22.4-dist \
  /nix/store/wklx84isa2jjhyvxrv5h3ifmgq42z8ls-python3.13-vllm-0.32.0 \
  /nix/store/kcsgrqpxklx8ljlmva5xbg70y95j2h9x-python3.13-vllm-0.32.0-dist \
  /nix/store/yssr3ljgliv4qx39wln1krrndk5h4l7h-python3.14-kaldi-native-fbank-1.22.4-dist \
  /nix/store/6zpqsgvlw7xkp3nij5zz7660h7bg3vba-python3.14-kaldi-native-fbank-1.22.4 \
  /nix/store/02gw51dib1i6m7vxg7pc3yasp3mfmgv6-python3.13-kserve-0.21.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/a6xxbnmrpid7i3mg98q4bv06q7i4zl5q-python3.13-kaldi-native-fbank-1.22.4-dist \
  /nix/store/1v5mny9ippbj7nixvlhll6bcm7zlhbqf-music-assistant-2.10.8-dist \
  /nix/store/wn81dis6c6n6k7qcwzsanfvqanbk0bk0-python3.13-kaldi-native-fbank-1.22.4 \
  /nix/store/6bjaczhjv4ch7f1a78r671iw9893kryv-python3.14-kaldi-native-fbank-1.22.4-dist \
  /nix/store/1ncf6r2z23f8vlgn2xdhhjyqvydfdzww-music-assistant-2.10.8 \
  /nix/store/3h5904i7d0am40rc6qz3kfrh29fjrb43-python3.14-kaldi-native-fbank-1.22.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/b6sg2q0mjqidakzsi4vpyzypqw88rq78-python3.13-kaldi-native-fbank-1.22.4 \
  /nix/store/hpa414jb68ia0cc1hsa73sdhq1s1yb3w-python3.14-kaldi-native-fbank-1.22.4 \
  /nix/store/kk62m8dddla1kjc078rl4ri8i025crb6-python3.14-kaldi-native-fbank-1.22.4-dist \
  /nix/store/wja48iz98bf6fg032kr1q74di6n607mr-python3.13-kaldi-native-fbank-1.22.4-dist
```
---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- python313Packages.vllm-tt-plugin

  :x: 2 packages failed to build:

- python313Packages.torchrl
- music-assistant

  :white_check_mark: 5 packages built:

- python313Packages.kaldi-native-fbank
- python313Packages.vllm
- python314Packages.kaldi-native-fbank
- vllm
- python313Packages.kserve

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.kaldi-native-fbank
- python313Packages.kaldi-native-fbank
- music-assistant

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.kaldi-native-fbank
- python314Packages.kaldi-native-fbank
