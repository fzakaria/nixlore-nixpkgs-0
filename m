From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hmcl: 3.17.1 -> 3.17.2
Date: Sat, 21 Nov 2026 02:50:29 +0000
Message-ID: <591128.c7056197731@nixpkgs.nixlore.dev>
In-Reply-To: <591128@nixpkgs.nixlore.dev>
References: <591128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591128#issuecomment-7056197731
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`ba6f2de`](https://github.com/Defelo/nixpkgs-review-gha/commit/ba6f2de8683b9bfbe57461a51fc78a82798ca1f8))

Command: `nixpkgs-review pr 591128`
Commit: [`5c4855c0ba430423f7f180f3fbba991439da77f1`](https://github.com/NixOS/nixpkgs/commit/5c4855c0ba430423f7f180f3fbba991439da77f1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5c4855c0ba430423f7f180f3fbba991439da77f1..pull/591128/head))
Merge: [`56cc256e2baad64be32a35d513a8ddd1260b9429`](https://github.com/NixOS/nixpkgs/commit/56cc256e2baad64be32a35d513a8ddd1260b9429)

Triggered by @Misaka13514 (54669781)
Logs: https://github.com/Misaka13514/nixpkgs-review-gha/actions/runs/44855915160/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/csrz28rk955dd6n4fnmqf402lly9xh2z-hmcl-3.17.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/i74s5dcknnv078l7yszl1nzlj1xryph9-hmcl-3.17.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/3zi73r2zbw0r1m7r7r653rq2l72d4gwx-hmcl-3.17.2
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- hmcl

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- hmcl

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- hmcl
