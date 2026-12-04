From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.microsoft-kiota-serialization-text: 1.18.0 -> 1.19.0
Date: Fri, 04 Dec 2026 22:08:05 +0000
Message-ID: <597438.c7425567257@nixpkgs.nixlore.dev>
In-Reply-To: <597438@nixpkgs.nixlore.dev>
References: <597438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597438#issuecomment-7425567257
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`6c44435`](https://github.com/Defelo/nixpkgs-review-gha/commit/6c44435108bc2248e80d85effc2071e00292c861))

Command: `nixpkgs-review pr 597438`
Commit: [`94d6f3a2283d9b292455612f416929ff24860056`](https://github.com/NixOS/nixpkgs/commit/94d6f3a2283d9b292455612f416929ff24860056) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/94d6f3a2283d9b292455612f416929ff24860056..pull/597438/head))
Merge: [`dcfc0a402d6486a63ce470ead379b74fc7ca4c5c`](https://github.com/NixOS/nixpkgs/commit/dcfc0a402d6486a63ce470ead379b74fc7ca4c5c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/47429299687/attempts/1

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zhs83273k3slcghac6zhawjd49ydbv1f-python3.14-parsedmarc-11.0.4 \
  /nix/store/3x3m3p9p7z89iksvwnbxdgbrszv88nqd-python3.14-microsoft-kiota-serialization-text-1.19.0-dist \
  /nix/store/7kmvak1npa4a33y448yb1n76413h0sgs-python3.13-parsedmarc-11.0.4-dashboard \
  /nix/store/pgcdqvdyv2rm33kbmz89q473q42av2cc-python3.14-parsedmarc-11.0.4-dist \
  /nix/store/8n5hv4wn1s1s3b8l4p1iixw8z5fx6wkk-python3.13-microsoft-kiota-serialization-text-1.19.0-dist \
  /nix/store/dnvick7ljn7bz5973azw1jabglmc7d0j-python3.14-parsedmarc-11.0.4 \
  /nix/store/sali7vlc9mzp931l1jlbr4xqfxkbm00p-prowler-5.53.0-dist \
  /nix/store/ia6ywrlrr55v62kkrmywr5w291jzgfg6-prowler-5.53.0 \
  /nix/store/sh0g7rhx7yqbbfbmylpz06213lh44zgc-python3.13-parsedmarc-11.0.4-dist \
  /nix/store/25xwsszir8gzmld278wm3vb3fvmfsrbi-python3.13-microsoft-kiota-serialization-text-1.19.0 \
  /nix/store/2jqnk05kqzbgmvdmgk5xdg5nqpnvd9hi-python3.14-mailsuite-2.3.7-dist \
  /nix/store/j6dm1n38h4j49i5nq02qdkwm30qk8ybl-python3.14-msgraph-sdk-1.67.0-dist \
  /nix/store/9s7ydiasih0dicbl7575r7jri5pfisnn-python3.13-msgraph-sdk-1.67.0 \
  /nix/store/cfz475hb0lmd5wpaldfj8dizlv6dsbpj-python3.13-mailsuite-2.3.7-dist \
  /nix/store/yvvq5ch18jp9hxh9hgic3c6yxpiki0h0-python3.14-parsedmarc-11.0.4-dist \
  /nix/store/qsdz1fd4g8q83ycm3ccrdq8bx24ipmba-python3.13-parsedmarc-11.0.4 \
  /nix/store/n4bvc0y3rnyx7n191i24wim3ba319dzj-python3.13-mailsuite-2.3.7 \
  /nix/store/d5rwly6jvy1xyfhnf5qqxp8hl4mf2jbi-python3.14-mailsuite-2.3.7 \
  /nix/store/2169gnxik3hb1jfyc2slhc49nlpcpdc6-python3.14-parsedmarc-11.0.4-dashboard \
  /nix/store/mbm4rmg15y51ygdxxwkr3sqwn94898f7-python3.13-msgraph-sdk-1.67.0-dist \
  /nix/store/9xz39scjj0wq84lm43d9yzh9dziscfxj-python3.14-parsedmarc-11.0.4-dashboard \
  /nix/store/s3fbzc6z37vnrjln48q6s2rbdwwvlpky-python3.14-microsoft-kiota-serialization-text-1.19.0 \
  /nix/store/g19ccpzqsg8cq21r6gyjgdycv1g1m8aw-python3.14-msgraph-sdk-1.67.0
```
---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- cartography

  :white_check_mark: 10 packages built:

- parsedmarc
- prowler
- python313Packages.mailsuite
- python313Packages.microsoft-kiota-serialization-text
- python313Packages.msgraph-sdk
- python313Packages.parsedmarc
- python314Packages.mailsuite
- python314Packages.microsoft-kiota-serialization-text
- python314Packages.msgraph-sdk
- python314Packages.parsedmarc
