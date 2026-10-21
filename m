From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reco: 5.2.1 -> 5.2.2
Date: Wed, 21 Oct 2026 09:27:33 +0000
Message-ID: <570129.c6312640861@nixpkgs.nixlore.dev>
In-Reply-To: <570129@nixpkgs.nixlore.dev>
References: <570129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570129#issuecomment-6312640861
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 570129`
Commit: [`9a5e836ac741df887eae3428c6b0738f135aa6bf`](https://github.com/NixOS/nixpkgs/commit/9a5e836ac741df887eae3428c6b0738f135aa6bf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9a5e836ac741df887eae3428c6b0738f135aa6bf..pull/570129/head))
Merge: [`5be0f3ba06b63854351153a6761f6c1baed363d3`](https://github.com/NixOS/nixpkgs/commit/5be0f3ba06b63854351153a6761f6c1baed363d3)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39576068868/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x6n9iqmqw689fwpzmh95ay8k9xlq614p-reco-5.2.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nnydw0qfgg60gw1s14wkpf3c4j8qhwz5-reco-5.2.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- reco

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- reco

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
