From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clusterctl: 1.13.4 -> 1.14.4
Date: Fri, 23 Oct 2026 12:40:29 +0000
Message-ID: <551603.c6365093766@nixpkgs.nixlore.dev>
In-Reply-To: <551603@nixpkgs.nixlore.dev>
References: <551603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551603#issuecomment-6365093766
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 551603`
Commit: [`cb64615ed72b3ae4d56f1b1e406b4e572c997ed4`](https://github.com/NixOS/nixpkgs/commit/cb64615ed72b3ae4d56f1b1e406b4e572c997ed4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cb64615ed72b3ae4d56f1b1e406b4e572c997ed4..pull/551603/head))
Merge: [`8ef8f32f513f0e34a8dd46eb51e8f041b7cb80e3`](https://github.com/NixOS/nixpkgs/commit/8ef8f32f513f0e34a8dd46eb51e8f041b7cb80e3)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39953425728/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jq23h93igzf1nnfsc801f6pl3q2s8ckf-clusterctl-1.14.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zi1j09i1cgdsj4s3s7v5cb81rx6w3h3l-clusterctl-1.14.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d53xfg2r625qv71drd9yd075bb7j91wa-clusterctl-1.14.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- clusterctl

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- clusterctl

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- clusterctl
