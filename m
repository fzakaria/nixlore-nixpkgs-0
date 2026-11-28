From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aioproxmox: 0.1.5 -> 0.2.1
Date: Sat, 28 Nov 2026 02:54:38 +0000
Message-ID: <594407.c7232672026@nixpkgs.nixlore.dev>
In-Reply-To: <594407@nixpkgs.nixlore.dev>
References: <594407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594407#issuecomment-7232672026
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594407`
Commit: [`12f5532aa0dfea9de1fe068352205629519ce30c`](https://github.com/NixOS/nixpkgs/commit/12f5532aa0dfea9de1fe068352205629519ce30c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/12f5532aa0dfea9de1fe068352205629519ce30c..pull/594407/head))
Merge: [`de1e03770d71681bd91a6f9fecf4e226c9a9a301`](https://github.com/NixOS/nixpkgs/commit/de1e03770d71681bd91a6f9fecf4e226c9a9a301)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46099625899/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/96ikfv12627nhslfh8dn2f345v5l0s3s-python3.14-aioproxmox-0.1.7 \
  /nix/store/qs79mnv89yr40zc8jpi3v28q2lyx6iyk-python3.14-aioproxmox-0.1.7-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rwch5nsy199ayhli3kc2sbf6rd6jyy66-python3.14-aioproxmox-0.1.7-dist \
  /nix/store/7qgjardxb93wi4kpcpriwqir5hlxc74m-python3.14-aioproxmox-0.1.7
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k01lyhihkvqmr60dbc9ndk37dk9rgylf-python3.14-aioproxmox-0.1.7 \
  /nix/store/rbsnwn22idzi6b0h72c2hmi2am7ybq4v-python3.14-aioproxmox-0.1.7-dist
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- python314Packages.aioproxmox

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- python314Packages.aioproxmox

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- python314Packages.aioproxmox
