From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] capnproto-rust: 0.27.0 -> 0.28.1
Date: Fri, 27 Nov 2026 12:08:40 +0000
Message-ID: <594010.c7217890550@nixpkgs.nixlore.dev>
In-Reply-To: <594010@nixpkgs.nixlore.dev>
References: <594010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594010#issuecomment-7217890550
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594010`
Commit: [`d85abd3f76c8f115802becc9e520cffc3f538e26`](https://github.com/NixOS/nixpkgs/commit/d85abd3f76c8f115802becc9e520cffc3f538e26) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d85abd3f76c8f115802becc9e520cffc3f538e26..pull/594010/head))
Merge: [`965f002addef8ecdfc2ffd23d87cd7208a7834c7`](https://github.com/NixOS/nixpkgs/commit/965f002addef8ecdfc2ffd23d87cd7208a7834c7)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45994703880/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gj36kws28a2ylq4wnpfp71v9kxs45nvw-capnproto-rust-0.28.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jgq0agjrvvmsp07p3a5j3p20ykps7a7y-capnproto-rust-0.28.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l1ik0lgp3ls81hs79znqzqm1m20n8944-capnproto-rust-0.28.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- capnproto-rust

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- capnproto-rust

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- capnproto-rust
