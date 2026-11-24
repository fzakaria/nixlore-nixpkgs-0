From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] just-lsp: 0.11.1 -> 0.11.2
Date: Tue, 24 Nov 2026 05:41:26 +0000
Message-ID: <592295.c7123182752@nixpkgs.nixlore.dev>
In-Reply-To: <592295@nixpkgs.nixlore.dev>
References: <592295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592295#issuecomment-7123182752
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592295`
Commit: [`8bc640b8c4b7ffb53134eae7c79be7f1eb71f657`](https://github.com/NixOS/nixpkgs/commit/8bc640b8c4b7ffb53134eae7c79be7f1eb71f657) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8bc640b8c4b7ffb53134eae7c79be7f1eb71f657..pull/592295/head))
Merge: [`d8123651b014b5f5ef7c3709301ad8aa6030580c`](https://github.com/NixOS/nixpkgs/commit/d8123651b014b5f5ef7c3709301ad8aa6030580c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45333698606/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/476xad2l6yfzhgfncd8siad6bdqp52az-just-lsp-0.11.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hbpswpxpy54npz58bspmp0d36wn6axpz-just-lsp-0.11.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hc0j0v256ffkycayh916xa28i3my5j3b-just-lsp-0.11.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- just-lsp

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- just-lsp

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- just-lsp
