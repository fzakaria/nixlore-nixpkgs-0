From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] commons-fileupload: 1.5 -> 1.6.0
Date: Sun, 25 Oct 2026 10:30:44 +0000
Message-ID: <577592.c6396528087@nixpkgs.nixlore.dev>
In-Reply-To: <577592@nixpkgs.nixlore.dev>
References: <577592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577592#issuecomment-6396528087
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 577592`
Commit: [`5f7af394fd285cd24f9e570adfce2365e8d395c0`](https://github.com/NixOS/nixpkgs/commit/5f7af394fd285cd24f9e570adfce2365e8d395c0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5f7af394fd285cd24f9e570adfce2365e8d395c0..pull/577592/head))
Merge: [`0955820bfa518208699a88f1a6b97f03997f1617`](https://github.com/NixOS/nixpkgs/commit/0955820bfa518208699a88f1a6b97f03997f1617)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40184819737/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/b38ccb7iqj14h2532zkk3mxym7j0qzvb-commons-fileupload-1.6.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j0mqcxvaz3nvxpz5hdcb1fpmkdgfyyp5-commons-fileupload-1.6.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sbixbpffa60lfqig8rvcwn9xkdkv7d35-commons-fileupload-1.6.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- commons-fileupload

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- commons-fileupload

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- commons-fileupload
