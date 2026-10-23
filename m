From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glooctl: 1.22.0 -> 1.22.8
Date: Fri, 23 Oct 2026 12:18:49 +0000
Message-ID: <552062.c6364701909@nixpkgs.nixlore.dev>
In-Reply-To: <552062@nixpkgs.nixlore.dev>
References: <552062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552062#issuecomment-6364701909
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 552062`
Commit: [`e4e6bd68b9771cf6ed12d11f78dc8f622e02ee44`](https://github.com/NixOS/nixpkgs/commit/e4e6bd68b9771cf6ed12d11f78dc8f622e02ee44) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e4e6bd68b9771cf6ed12d11f78dc8f622e02ee44..pull/552062/head))
Merge: [`7426d876a84ba1a84531f858aa5b1162519d42c3`](https://github.com/NixOS/nixpkgs/commit/7426d876a84ba1a84531f858aa5b1162519d42c3)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39951192995/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/a4lwcfcwyh2ny0ysdkng0sxwy0vvndpv-glooctl-1.22.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gcs6i27qcpjiwp97gxchc3mnvsbq6jwc-glooctl-1.22.5
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w7p9iyss4il13c6wjsrqikzs5xjrfxsz-glooctl-1.22.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- glooctl

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- glooctl

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- glooctl
