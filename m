From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aioabrp: 0.9.0 -> 0.10.0
Date: Sat, 28 Nov 2026 03:07:08 +0000
Message-ID: <594390.c7232805829@nixpkgs.nixlore.dev>
In-Reply-To: <594390@nixpkgs.nixlore.dev>
References: <594390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594390#issuecomment-7232805829
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594390`
Commit: [`a1e130a66655ebacc94480945d61812decc62709`](https://github.com/NixOS/nixpkgs/commit/a1e130a66655ebacc94480945d61812decc62709) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a1e130a66655ebacc94480945d61812decc62709..pull/594390/head))
Merge: [`0bd593165648a7f7c1082ac853c3ec66f3dd18ed`](https://github.com/NixOS/nixpkgs/commit/0bd593165648a7f7c1082ac853c3ec66f3dd18ed)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46100693854/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r6l9cpc850k5makfvsqc9laraahbzzkr-homeassistant-test-abrp-2026.11.3 \
  /nix/store/6h1z12ha5ha3bx2kdvcs3f3jpjlqhkw2-python3.14-aioabrp-0.10.0-dist \
  /nix/store/815ccki0sd7mvafccvja9fmrs5n7vmw7-python3.14-aioabrp-0.10.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cz78kpjhjzmvzxiacq0dqj0616m5n1qy-homeassistant-test-abrp-2026.11.3 \
  /nix/store/99k0gsgzfslzjswsnz2nqhpdb21wvb8m-python3.14-aioabrp-0.10.0-dist \
  /nix/store/nw7q8zvb655wk2siqc74c2yvdfrcj3k5-python3.14-aioabrp-0.10.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/h9z7smzd7r1d0ms86dlzi1smiyksrr5h-python3.14-aioabrp-0.10.0-dist \
  /nix/store/c7v83b1a38xa5msl4vkxvi24kfh7qgwr-python3.14-aioabrp-0.10.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.aioabrp
- tests.home-assistant-components.abrp

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.aioabrp
- tests.home-assistant-components.abrp

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- python314Packages.aioabrp
