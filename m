From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpar: 1.1 -> 2.0
Date: Fri, 23 Oct 2026 02:40:37 +0000
Message-ID: <559236.c6356084177@nixpkgs.nixlore.dev>
In-Reply-To: <559236@nixpkgs.nixlore.dev>
References: <559236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559236#issuecomment-6356084177
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 559236`
Commit: [`7b037d6338709c307ea4c4f3f35ad8abc81fce81`](https://github.com/NixOS/nixpkgs/commit/7b037d6338709c307ea4c4f3f35ad8abc81fce81) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7b037d6338709c307ea4c4f3f35ad8abc81fce81..pull/559236/head))
Merge: [`a0adf6d05ea84b5de08d02fe6036c09b3eddf9c0`](https://github.com/NixOS/nixpkgs/commit/a0adf6d05ea84b5de08d02fe6036c09b3eddf9c0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39890243962/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/li6qc8n96yw1s7f22ncra37wq24gpxxi-xpar-2.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nlyjpyhj3d2cm9j899z0davvq4q9fxi4-xpar-2.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lfckff10avjd7vm6cv4i4icxa7ma5gb3-xpar-2.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- xpar

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- xpar

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- xpar
