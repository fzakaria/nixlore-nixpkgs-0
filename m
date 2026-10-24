From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentelemetry-collector-builder: 0.155.0 -> 0.156.0
Date: Sat, 24 Oct 2026 21:40:21 +0000
Message-ID: <539210.c6389871396@nixpkgs.nixlore.dev>
In-Reply-To: <539210@nixpkgs.nixlore.dev>
References: <539210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539210#issuecomment-6389871396
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 539210`
Commit: [`255b9ded14cea065d35b1b03b2b5033b18741600`](https://github.com/NixOS/nixpkgs/commit/255b9ded14cea065d35b1b03b2b5033b18741600) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/255b9ded14cea065d35b1b03b2b5033b18741600..pull/539210/head))
Merge: [`89a306d88e888fc1e0618cb47e747e53339813be`](https://github.com/NixOS/nixpkgs/commit/89a306d88e888fc1e0618cb47e747e53339813be)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40134866594/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l5phdc6xr9q9x4af3v0w4wgdkkns8lwh-ocb-0.156.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cys58z9w0xrvb1wbh3g7fd8648i91xfn-ocb-0.156.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4j8npxyazcxxpdc7g8s34g4x1lrm190s-ocb-0.156.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- opentelemetry-collector-builder

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- opentelemetry-collector-builder

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- opentelemetry-collector-builder
