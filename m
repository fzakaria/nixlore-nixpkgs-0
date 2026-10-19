From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flashback: init at 2.30.0
Date: Mon, 19 Oct 2026 23:36:37 +0000
Message-ID: <430102.c6279727001@nixpkgs.nixlore.dev>
In-Reply-To: <430102@nixpkgs.nixlore.dev>
References: <430102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430102#issuecomment-6279727001
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 430102`
Commit: [`bf7e4a04912ac23754afd8649a2df682a803859d`](https://github.com/NixOS/nixpkgs/commit/bf7e4a04912ac23754afd8649a2df682a803859d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bf7e4a04912ac23754afd8649a2df682a803859d..pull/430102/head))
Merge: [`e5a3a4f3cc644e5c69b3b94d1d9cf7b30e7843e8`](https://github.com/NixOS/nixpkgs/commit/e5a3a4f3cc644e5c69b3b94d1d9cf7b30e7843e8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39342097599/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pmhxqhly34f8vvz8j1n61dgqwhrmd6v2-flashback-2.30.0-dist \
  /nix/store/4l9xmk0rf2dnmy4073z1d47pmb65ra56-flashback-2.30.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4br654h3ayx7b3giwf74khm2qnfybvzk-flashback-2.30.0 \
  /nix/store/4sx2cydrsmj0blbw98szwnd0r7invb17-flashback-2.30.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7bj4i147kq5nwlaxmqgjl3wfdfchab2s-flashback-2.30.0-dist \
  /nix/store/2jggrh7cmg1rqnfv41jh1qvqzhr5wz8m-flashback-2.30.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- flashback

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- flashback

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- flashback
