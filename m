From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.towncrier: 25.8.0 -> 26.9.0
Date: Thu, 22 Oct 2026 01:38:43 +0000
Message-ID: <566809.c6330588909@nixpkgs.nixlore.dev>
In-Reply-To: <566809@nixpkgs.nixlore.dev>
References: <566809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566809#issuecomment-6330588909
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 566809`
Commit: [`002c89fe4d604b8fe858b92e2e8b21812b47eaa6`](https://github.com/NixOS/nixpkgs/commit/002c89fe4d604b8fe858b92e2e8b21812b47eaa6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/002c89fe4d604b8fe858b92e2e8b21812b47eaa6..pull/566809/head))
Merge: [`2e1245ef99367146bae4c249a15eee0ee11c0d73`](https://github.com/NixOS/nixpkgs/commit/2e1245ef99367146bae4c249a15eee0ee11c0d73)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39706465347/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zfnv6ignzj2zd2xy46hz5rcv0y4ld1fc-python3.13-towncrier-26.9.0-dist \
  /nix/store/pjszn372qzq91nkqj8pzs9igjj6wfamj-python3.13-towncrier-26.9.0 \
  /nix/store/isbv3s80ny8wg0pw9p60yarh55rmgiqs-python3.14-towncrier-26.9.0-dist \
  /nix/store/mwri7q6wr09w9mqpbi4yajqijms5z1c1-python3.14-towncrier-26.9.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wxqmkzc5bn3mfdyjhc59718g5jjwjjky-python3.13-towncrier-26.9.0-dist \
  /nix/store/fchw6fmz6y7bv6ig70m0l3842pdalgm6-python3.14-towncrier-26.9.0-dist \
  /nix/store/ix6klj24z0g2k2lbq613klcd9n6xw4mn-python3.13-towncrier-26.9.0 \
  /nix/store/b24f5mzhhry08vy0bjsqgbprk4pv2n0l-python3.14-towncrier-26.9.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9h52ymcnyng3f0c046mihb724ijyv579-python3.14-towncrier-26.9.0-dist \
  /nix/store/scczcb3l0c88ddn353cw5fp2ghr8k39w-python3.13-towncrier-26.9.0-dist \
  /nix/store/aa041v3g4zxbni9vvzxvf9fggrspp8gy-python3.13-towncrier-26.9.0 \
  /nix/store/2f6nh5qas5b9x3vrnqgsdla3nhv6k95c-python3.14-towncrier-26.9.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.towncrier
- python313Packages.towncrier

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.towncrier
- python314Packages.towncrier

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.towncrier
- python314Packages.towncrier
