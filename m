From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc2go: 0.12.1 -> 0.12.2
Date: Sat, 24 Oct 2026 04:21:30 +0000
Message-ID: <524299.c6379794711@nixpkgs.nixlore.dev>
In-Reply-To: <524299@nixpkgs.nixlore.dev>
References: <524299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524299#issuecomment-6379794711
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 524299 --eval local`
Commit: [`a792c5b039320ff8f1970f034e382a8cd3b77b3d`](https://github.com/NixOS/nixpkgs/commit/a792c5b039320ff8f1970f034e382a8cd3b77b3d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a792c5b039320ff8f1970f034e382a8cd3b77b3d..pull/524299/head))
Merge: [`345ed6547ac3003adb65346db4b8f3dd73fd7fbb`](https://github.com/NixOS/nixpkgs/commit/345ed6547ac3003adb65346db4b8f3dd73fd7fbb)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40060803155/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z19x6d6zg9nj52ka3j4jkz1rj580i9dj-doc2go-0.12.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/556rpb35jvks5wrxcpzkpjp7p7c0h2c7-doc2go-0.12.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0x1aca8rf9ag76376v8va3rq0cb2snkl-doc2go-0.12.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- doc2go

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- doc2go

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- doc2go
