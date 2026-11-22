From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloudlog: 2.8.22 -> 2.9.0
Date: Sun, 22 Nov 2026 09:05:43 +0000
Message-ID: <591574.c7076928365@nixpkgs.nixlore.dev>
In-Reply-To: <591574@nixpkgs.nixlore.dev>
References: <591574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591574#issuecomment-7076928365
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 591574`
Commit: [`978a0d0ccf47ec6b0006e16bcbdbc2424501f307`](https://github.com/NixOS/nixpkgs/commit/978a0d0ccf47ec6b0006e16bcbdbc2424501f307) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/978a0d0ccf47ec6b0006e16bcbdbc2424501f307..pull/591574/head))
Merge: [`037e6c5a780e5d9f60aeb61d69d4283601e6afcc`](https://github.com/NixOS/nixpkgs/commit/037e6c5a780e5d9f60aeb61d69d4283601e6afcc)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45004642266/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/amrphx15mlf3p63wkznnzwq1vfnf7q3z-cloudlog-2.9.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/njdsfpk4lagwwfgxi9kilx43pwhfds4r-cloudlog-2.9.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ngcgzldmzqhniv00nkdy9z4q0z7q0brz-cloudlog-2.9.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cloudlog

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cloudlog

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- cloudlog
