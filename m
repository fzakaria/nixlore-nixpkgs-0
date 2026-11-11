From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pshash: 0.1.23.1 -> 0.1.23.2
Date: Wed, 11 Nov 2026 10:23:57 +0000
Message-ID: <586635.c6793309422@nixpkgs.nixlore.dev>
In-Reply-To: <586635@nixpkgs.nixlore.dev>
References: <586635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586635#issuecomment-6793309422
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 586635`
Commit: [`2a6f4ef222ad37153f829d8b6b8372929071a2e3`](https://github.com/NixOS/nixpkgs/commit/2a6f4ef222ad37153f829d8b6b8372929071a2e3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2a6f4ef222ad37153f829d8b6b8372929071a2e3..pull/586635/head))
Merge: [`e3587df1e36ac5541b424ceb048af57fa7069be1`](https://github.com/NixOS/nixpkgs/commit/e3587df1e36ac5541b424ceb048af57fa7069be1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43002403856/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/apkxx8hmrx81dhf6yjbqda85xvikf9bc-pshash-0.1.23.2 \
  /nix/store/7nzym9ndj4q4zjxr25mra33hnqya011p-pshash-0.1.23.2-doc
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n2kvv21cngr3pzh9sccw02fmw96vn1yz-pshash-0.1.23.2-doc \
  /nix/store/c33429m48iqwp0rjq9hap6vfnsl989wf-pshash-0.1.23.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0zwrirbmc8gp1s5qawcy6l26lwf8mgi4-pshash-0.1.23.2-doc \
  /nix/store/s442bdwffd0mm0c6nhi44wp63sbvbinx-pshash-0.1.23.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- pshash

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- pshash

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- pshash
