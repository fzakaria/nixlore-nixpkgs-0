From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] benchexec: 3.36 -> 3.37
Date: Mon, 30 Nov 2026 08:53:18 +0000
Message-ID: <595385.c7273467955@nixpkgs.nixlore.dev>
In-Reply-To: <595385@nixpkgs.nixlore.dev>
References: <595385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595385#issuecomment-7273467955
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595385`
Commit: [`3fdcadade53d97e1dd66d9671d955bae7fc329ec`](https://github.com/NixOS/nixpkgs/commit/3fdcadade53d97e1dd66d9671d955bae7fc329ec) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3fdcadade53d97e1dd66d9671d955bae7fc329ec..pull/595385/head))
Merge: [`41a1d431eeb236b80937f3598c7bfd903cdeabf9`](https://github.com/NixOS/nixpkgs/commit/41a1d431eeb236b80937f3598c7bfd903cdeabf9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46385299834/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k7vky976zhxzhfc511k53fnfhgc0y58v-benchexec-3.37 \
  /nix/store/r286xvlwl58pdkgs9zczg6q98v5z8wji-benchexec-3.37-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p7fnp1h8x3qxa92np2572lw279hf101q-benchexec-3.37-dist \
  /nix/store/lssaqapqf5vvzjaqj8a14k1q53vraapw-benchexec-3.37
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- benchexec

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- benchexec
