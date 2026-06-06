From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] source-han-*: use installFonts, modernize
Date: Sat, 06 Jun 2026 22:05:27 +0000
Message-ID: <528954.c4640525614@nixpkgs.nixlore.dev>
In-Reply-To: <528954@nixpkgs.nixlore.dev>
References: <528954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528954#issuecomment-4640525614
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 528954`
Commit: [`259ad945e933b57a8f8ba13637c1beb37acb60f9`](https://github.com/NixOS/nixpkgs/commit/259ad945e933b57a8f8ba13637c1beb37acb60f9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/259ad945e933b57a8f8ba13637c1beb37acb60f9..pull/528954/head))
Merge: [`b2d584f91d284978241e95ac8cf88b6f71ae0cb2`](https://github.com/NixOS/nixpkgs/commit/b2d584f91d284978241e95ac8cf88b6f71ae0cb2)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/27075052131

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-528954-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/s2lj9yqznwg69lsw1yg7qrdj0x2nbml5-source-han-mono-1.002 \
  /nix/store/v0ivkj01pfgvcmal4njgh5c113mf6bbq-source-han-sans-2.005 \
  /nix/store/rn91ai9cqpzmi0rwkyhawj3q0jhbfyzy-source-han-serif-2.003
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-528954-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/5nqgq1g7rn5ll8s55d9c5v0jhhkg519n-source-han-mono-1.002 \
  /nix/store/8cv83yhzg3669wyz8507lj407n11gbfw-source-han-sans-2.005 \
  /nix/store/wlwjkl02w9m22qjhp6zy8axim9hvlm54-source-han-serif-2.003
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-528954-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/vydmqn30sk2zm5idf33wxd8wba0vwc3l-source-han-mono-1.002 \
  /nix/store/12cgny7gx2ywsp5bdl306z4ijssfswgr-source-han-sans-2.005 \
  /nix/store/6sk3bp4q72jcw97r4lj2m3grnfak2vbx-source-han-serif-2.003
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-528954-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/vaiiqb4r5gqgnk556k6ddnvmf71shnk1-source-han-mono-1.002 \
  /nix/store/nnssgh6drvv6i9yjjyhxffqsfgbqyrz5-source-han-sans-2.005 \
  /nix/store/l9bfr67wfgbf71yqwlyi22r7qplg5a81-source-han-serif-2.003
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- source-han-mono
- source-han-sans
- source-han-serif

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- source-han-mono
- source-han-sans
- source-han-serif

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 3 packages built:

- source-han-mono
- source-han-sans
- source-han-serif

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 3 packages built:

- source-han-mono
- source-han-sans
- source-han-serif
