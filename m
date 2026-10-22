From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.langchain-deepseek: 1.1.0 -> 1.1.1
Date: Thu, 22 Oct 2026 01:44:04 +0000
Message-ID: <566779.c6330658342@nixpkgs.nixlore.dev>
In-Reply-To: <566779@nixpkgs.nixlore.dev>
References: <566779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566779#issuecomment-6330658342
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 566779`
Commit: [`1444b6f78a4900260ff9c198c10aa16554062963`](https://github.com/NixOS/nixpkgs/commit/1444b6f78a4900260ff9c198c10aa16554062963) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1444b6f78a4900260ff9c198c10aa16554062963..pull/566779/head))
Merge: [`98ba629feb37626bea94336d3363b3b17bc8ed28`](https://github.com/NixOS/nixpkgs/commit/98ba629feb37626bea94336d3363b3b17bc8ed28)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39706932661/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n78gxwvvrq9kd1ianib5lsl2ls1bvqay-python3.14-langchain-deepseek-1.1.1 \
  /nix/store/llf61npalm6jb4slp4dwp25cp8rhrglb-python3.13-langchain-deepseek-1.1.1-dist \
  /nix/store/h3ban9zqrzfkgvh91ssfy4gpn6pmls27-python3.13-langchain-deepseek-1.1.1 \
  /nix/store/miby03g5805l9s7a9cv8hyj7n8vrh4yj-python3.14-langchain-deepseek-1.1.1-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zhjs9i9m651mby3r2iwbwjldqyjjliwv-python3.13-langchain-deepseek-1.1.1 \
  /nix/store/qcr2i8j5yp3hw43i3ss7k9hk7ch38qzm-python3.14-langchain-deepseek-1.1.1 \
  /nix/store/n4q0cknz56b8njpianf1rdkkaax2qisr-python3.13-langchain-deepseek-1.1.1-dist \
  /nix/store/dr39qlb8vb4836fjmyw0g2919jjb4psb-python3.14-langchain-deepseek-1.1.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3lmnwzywgnw3y4aigim7khm1fbfn34m0-python3.14-langchain-deepseek-1.1.1-dist \
  /nix/store/fhsvg591ps82v04d957gkfy940fb8q0l-python3.13-langchain-deepseek-1.1.1 \
  /nix/store/xd7236d5fx9k58h2qw2lqncjwikha78x-python3.14-langchain-deepseek-1.1.1 \
  /nix/store/n5kg7ljh79d2f526hr1cic37ym6c0ag6-python3.13-langchain-deepseek-1.1.1-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.langchain-deepseek
- python313Packages.langchain-deepseek

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.langchain-deepseek
- python314Packages.langchain-deepseek

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.langchain-deepseek
- python314Packages.langchain-deepseek
