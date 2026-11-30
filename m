From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wmiexec-pro: 0.4.1-unstable-2026-03-24 -> 0.4.1
Date: Mon, 30 Nov 2026 00:41:08 +0000
Message-ID: <595032.c7265488607@nixpkgs.nixlore.dev>
In-Reply-To: <595032@nixpkgs.nixlore.dev>
References: <595032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595032#issuecomment-7265488607
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595032`
Commit: [`792de33bc5e65f841a32c48b29adb9ca0743fc76`](https://github.com/NixOS/nixpkgs/commit/792de33bc5e65f841a32c48b29adb9ca0743fc76) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/792de33bc5e65f841a32c48b29adb9ca0743fc76..pull/595032/head))
Merge: [`88cf595c402994d3573b9f5646f397f9bed526ef`](https://github.com/NixOS/nixpkgs/commit/88cf595c402994d3573b9f5646f397f9bed526ef)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46329443917/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ynsgxhzpf381m5wsdvc4jbb4zkhrsbrf-wmiexec-pro-0.4.1 \
  /nix/store/qyhnc9rfd57p2p9wkrlm6kn3wkmr36r4-wmiexec-pro-0.4.1-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kmnxzq29ymq3kvcj2dyqvb03lb6yvj53-wmiexec-pro-0.4.1 \
  /nix/store/n4107dflfng2qr5cafk7mavph343wsk2-wmiexec-pro-0.4.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rahpc6jny3qiv8g3svgya2sqsksr7qbi-wmiexec-pro-0.4.1-dist \
  /nix/store/gb3zsxyzl75ph3gz854aq03dzry112b8-wmiexec-pro-0.4.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- wmiexec-pro

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- wmiexec-pro

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- wmiexec-pro
