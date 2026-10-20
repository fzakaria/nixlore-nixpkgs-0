From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] recyclarr: 8.7.2 -> 8.7.3
Date: Tue, 20 Oct 2026 09:42:06 +0000
Message-ID: <573908.c6288086769@nixpkgs.nixlore.dev>
In-Reply-To: <573908@nixpkgs.nixlore.dev>
References: <573908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573908#issuecomment-6288086769
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 573908`
Commit: [`06034c26367731d6bc46977c6cd307f18c9ac536`](https://github.com/NixOS/nixpkgs/commit/06034c26367731d6bc46977c6cd307f18c9ac536) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/06034c26367731d6bc46977c6cd307f18c9ac536..pull/573908/head))
Merge: [`9e4404af8448f027e3482fde766ff10b69084043`](https://github.com/NixOS/nixpkgs/commit/9e4404af8448f027e3482fde766ff10b69084043)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39399874479/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qcz08xw6iq6w9xbd595fwdx3yzp8crzw-recyclarr-8.7.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nyvh53v2avzmb5946zc564l1wfl19nl6-recyclarr-8.7.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- recyclarr

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- recyclarr

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- recyclarr
