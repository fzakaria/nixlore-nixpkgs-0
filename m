From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccusage: 20.0.17 -> 20.0.37
Date: Fri, 23 Oct 2026 09:56:30 +0000
Message-ID: <554143.c6362292213@nixpkgs.nixlore.dev>
In-Reply-To: <554143@nixpkgs.nixlore.dev>
References: <554143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554143#issuecomment-6362292213
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 554143`
Commit: [`b3aa57ade1bd5e4ae9567e468634e5608b013d67`](https://github.com/NixOS/nixpkgs/commit/b3aa57ade1bd5e4ae9567e468634e5608b013d67) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b3aa57ade1bd5e4ae9567e468634e5608b013d67..pull/554143/head))
Merge: [`8600b87bd34f5bf37e6f1079bba094447cf016b0`](https://github.com/NixOS/nixpkgs/commit/8600b87bd34f5bf37e6f1079bba094447cf016b0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39933224782/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/byphlnnwyxbpydbnvrn5wzxdijv6ilj3-ccusage-20.0.37
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0n4ymzafcvjl9xbqjsszx7dx6nyjc4z5-ccusage-20.0.37
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bkcjg3s0a38v2ka9jqf52a97zcbdfjzf-ccusage-20.0.37
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ccusage

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ccusage

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- ccusage
