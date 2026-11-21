From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.boto3-stubs: 1.44.7 -> 1.44.9
Date: Sat, 21 Nov 2026 22:12:03 +0000
Message-ID: <591375.c7070010618@nixpkgs.nixlore.dev>
In-Reply-To: <591375@nixpkgs.nixlore.dev>
References: <591375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591375#issuecomment-7070010618
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 591375`
Commit: [`951276509db022dd26c10920e99e411256ad8aca`](https://github.com/NixOS/nixpkgs/commit/951276509db022dd26c10920e99e411256ad8aca) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/951276509db022dd26c10920e99e411256ad8aca..pull/591375/head))
Merge: [`841220dcee4b5495e21d9b49db120c45e9862ce3`](https://github.com/NixOS/nixpkgs/commit/841220dcee4b5495e21d9b49db120c45e9862ce3)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44954648415/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2c1lgmy12iwh6cvjxspd3cqi6wxiccf1-aws-sam-cli-1.172.1-dist \
  /nix/store/nypi945pvay24dklv9vkc87khhwiprlv-python3.14-boto3-stubs-1.44.9 \
  /nix/store/v08iz96d38vfpqmvgxglg1anp0xbnw1j-aws-sam-cli-1.172.1 \
  /nix/store/m66vasazjqpd34x1np7hg4w2rqspb5dv-python3.14-boto3-stubs-1.44.9-dist \
  /nix/store/c3n8dacy6n4m17b3rzqb7rzb6wkqpdym-python3.13-boto3-stubs-1.44.9 \
  /nix/store/02awahcs7hrac6zdchf0mccpsgkfpbkm-python3.13-boto3-stubs-1.44.9-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ka1and5gaz5qh4nwddg9a5f3j2rskrpg-python3.13-boto3-stubs-1.44.9 \
  /nix/store/ag1dz864d54p2d85skv3rq1jnlk6j69z-aws-sam-cli-1.172.1 \
  /nix/store/b5bphda13z8www50bk2qdxxq7yf2znbh-aws-sam-cli-1.172.1-dist \
  /nix/store/12f2l0rnlb9ydjz2in2hbn4rrjw075jb-python3.14-boto3-stubs-1.44.9-dist \
  /nix/store/fpp3yhwsj4svwixbadscnw04dc91kmh8-python3.13-boto3-stubs-1.44.9-dist \
  /nix/store/1m81b4f7ibr2ianfzr7n362dr8m2wsvg-python3.14-boto3-stubs-1.44.9
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4h5hdajdpq6vk500ahm71gqc72pw65vx-python3.14-boto3-stubs-1.44.9-dist \
  /nix/store/4f06hyvn530bh5693ambicvjqwcm6r5p-python3.13-boto3-stubs-1.44.9-dist \
  /nix/store/vy754agm7p76gld0hrm5yqdir5lp1s3m-python3.13-boto3-stubs-1.44.9 \
  /nix/store/3m6r4vx5xhjzsn2z1ql632lxrnqc30xy-aws-sam-cli-1.172.1-dist \
  /nix/store/7jnacx1q19wprpzmql39k0fzf2r5hr14-aws-sam-cli-1.172.1 \
  /nix/store/m09x8njs65hrncwgv40v5wj31f8m2g20-python3.14-boto3-stubs-1.44.9
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.boto3-stubs
- python313Packages.boto3-stubs
- aws-sam-cli

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.boto3-stubs
- python314Packages.boto3-stubs
- aws-sam-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- aws-sam-cli
- python313Packages.boto3-stubs
- python314Packages.boto3-stubs
