From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluent-bit: 5.1.0 -> 5.1.5
Date: Fri, 23 Oct 2026 07:18:31 +0000
Message-ID: <555506.c6359662927@nixpkgs.nixlore.dev>
In-Reply-To: <555506@nixpkgs.nixlore.dev>
References: <555506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555506#issuecomment-6359662927
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 555506`
Commit: [`0d565d5a278d14061ba07f0dc9c92cec68479c59`](https://github.com/NixOS/nixpkgs/commit/0d565d5a278d14061ba07f0dc9c92cec68479c59) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0d565d5a278d14061ba07f0dc9c92cec68479c59..pull/555506/head))
Merge: [`e5a813cf2e317f6380a95475e9bdd5403230b675`](https://github.com/NixOS/nixpkgs/commit/e5a813cf2e317f6380a95475e9bdd5403230b675)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39916270589/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mr1f6jr4yf54wqfz9l3l879kcpsqifhx-fluent-bit-5.1.4-dev \
  /nix/store/0a4xiqmp48caxjzy4qz6jb8x7f1yxinh-fluent-bit-5.1.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p8ckrxq5nf3ip5ncv510rkrn679iv4i7-fluent-bit-5.1.4-dev \
  /nix/store/2z0h0awhv6i9k65zr7kz15d2wb8h3p27-fluent-bit-5.1.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- fluent-bit

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- fluent-bit

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
