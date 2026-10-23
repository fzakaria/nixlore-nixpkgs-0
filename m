From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammars.tree-sitter-c3: 0.11.0 -> 13.0.1
Date: Fri, 23 Oct 2026 04:30:55 +0000
Message-ID: <557892.c6357418982@nixpkgs.nixlore.dev>
In-Reply-To: <557892@nixpkgs.nixlore.dev>
References: <557892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557892#issuecomment-6357418982
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 557892`
Commit: [`769ab52f374b64d377fd742b0837b2be90fc4de9`](https://github.com/NixOS/nixpkgs/commit/769ab52f374b64d377fd742b0837b2be90fc4de9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/769ab52f374b64d377fd742b0837b2be90fc4de9..pull/557892/head))
Merge: [`5bf888e7a144c42a984be08cf28013499479ebff`](https://github.com/NixOS/nixpkgs/commit/5bf888e7a144c42a984be08cf28013499479ebff)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39900346399/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sygf3147x9yaxjvsqf2wrnrfs3990yan-tree-sitter-c3-0.12.0 \
  /nix/store/5k0c9i30x1ashz2ld7mvs2s7js8m75bx-python3.13-tree-sitter-c3-0.12.0 \
  /nix/store/bl5dk68784cypz6nbc6m2d4y11cczxdy-python3.14-tree-sitter-c3-0.12.0 \
  /nix/store/55ffdr0gwb7yic5papc234yc1kny6swa-diffsitter-0.8.4 \
  /nix/store/208x565hxj37z4iabbmdxp4yk3qcm356-python3.13-tree-sitter-c3-0.12.0-dist \
  /nix/store/hw7i6s0xma9zl3032fd1dd6zg1xma1h3-python3.14-tree-sitter-c3-0.12.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2hljv809xd90y84vg49dk832hgr2jv2f-python3.14-tree-sitter-c3-0.12.0 \
  /nix/store/9qma7w06vjc16a53g9zkgvdyx67zl838-python3.13-tree-sitter-c3-0.12.0-dist \
  /nix/store/ffi40pbiz5w111d068q8jq52ganckljz-python3.14-tree-sitter-c3-0.12.0-dist \
  /nix/store/x8624w7xfjbqy5mpzkn6gcrjasx6g7iq-diffsitter-0.8.4 \
  /nix/store/mifg2bqkjk4xicvd0ha7rqcarpjw827p-tree-sitter-c3-0.12.0 \
  /nix/store/396w735fnhdiq5xircisk845z9c8gwzf-python3.13-tree-sitter-c3-0.12.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j4zdvmkj34snaaqv0jfip2pid8zxifnm-python3.13-tree-sitter-c3-0.12.0-dist \
  /nix/store/nhfazi0mss510kc5b59jmv4hggr6kxl0-python3.14-tree-sitter-c3-0.12.0 \
  /nix/store/fhfnhbklz4a524jxjzsavy9slsv9wa44-tree-sitter-c3-0.12.0 \
  /nix/store/ipjg19xc9s50b7kpb8gihr8y4l0hcxlg-diffsitter-0.8.4 \
  /nix/store/qfl986p7i4adr1n15j2c6x7lvisc8fvq-python3.13-tree-sitter-c3-0.12.0 \
  /nix/store/iqipbr317n1d9m0xsa3fab1gdmyyqm3m-python3.14-tree-sitter-c3-0.12.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- diffsitter
- tree-sitter-grammars.tree-sitter-c3
- python314Packages.tree-sitter-grammars.tree-sitter-c3
- python313Packages.tree-sitter-grammars.tree-sitter-c3

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- diffsitter
- tree-sitter-grammars.tree-sitter-c3
- python313Packages.tree-sitter-grammars.tree-sitter-c3
- python314Packages.tree-sitter-grammars.tree-sitter-c3

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- diffsitter
- python313Packages.tree-sitter-grammars.tree-sitter-c3
- python314Packages.tree-sitter-grammars.tree-sitter-c3
- tree-sitter-grammars.tree-sitter-c3
