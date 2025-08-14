From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.symbolic: 12.16.1 -> 12.16.2
Date: Thu, 14 Aug 2025 12:52:09 +0000
Message-ID: <433642.c3188347354@nixpkgs.nixlore.dev>
In-Reply-To: <433642@nixpkgs.nixlore.dev>
References: <433642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433642#issuecomment-3188347354
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 433642 -a glitchtip.tests`
Commit: [`69ccc37f2cfb8781db4e64f7776761f41109358d`](https://github.com/NixOS/nixpkgs/commit/69ccc37f2cfb8781db4e64f7776761f41109358d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/69ccc37f2cfb8781db4e64f7776761f41109358d..pull/433642/head))
Merge: [`da250d249212d0a0b5a02ec8c3e85b061d3b5007`](https://github.com/NixOS/nixpkgs/commit/da250d249212d0a0b5a02ec8c3e85b061d3b5007)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/16965018649

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-433642-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/rcd6i6xd1np38bnxa901kidbnkh84lhd-blint-2.4.1 \
  /nix/store/7aay1hliwnxzp84jmnwi1bz5682y90p3-blint-2.4.1-dist \
  /nix/store/3ffmim3rvyj413bl1b5x7hn3wqxdnsi4-glitchtip-5.1.0 \
  /nix/store/z8zxx2dbhx1v1qvwabhw5mbrygacanh3-vm-test-run-glitchtip \
  /nix/store/b7cih1yxzdn4w049hv5ywg7b3jczgkla-python3.12-symbolic-12.16.2 \
  /nix/store/x0shq9qd50pwcyj3pm49g1fxqss8ha14-python3.12-symbolic-12.16.2-dist \
  /nix/store/n70ys542pnrgbjvy3y1hqvpa26zndq17-python3.13-symbolic-12.16.2 \
  /nix/store/kbfdr2n66g3im88350r9xcs86vmjplx9-python3.13-symbolic-12.16.2-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-433642-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/6mfyhwz93r0yzmgvn0cwlig1b41iqnh4-blint-2.4.1 \
  /nix/store/yv6jmi4brkynivskdms5bhsrpqi7w01w-blint-2.4.1-dist \
  /nix/store/m0zbap8l7frsm5dv5cv9mnl48hn08z9g-glitchtip-5.1.0 \
  /nix/store/x82dpizm5llwv1pdjx3v3qdrys5d7qlc-python3.12-symbolic-12.16.2 \
  /nix/store/aw0m75zpzbmwbqgqixydvc4g51mr5b0v-python3.12-symbolic-12.16.2-dist \
  /nix/store/pin5lfp39h58d08fyrdgh576yjzf2qk1-python3.13-symbolic-12.16.2 \
  /nix/store/5l6fzq4bzndjm2jznv5vxr99hr9d9gwx-python3.13-symbolic-12.16.2-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-433642-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/lnpagbz3b89b4m212qpn0agbzpay1wmv-blint-2.4.1 \
  /nix/store/rsym8n9061jhflkafbpgidasr3s1lmhi-blint-2.4.1-dist \
  /nix/store/9cgvjlm50f46kvinh3cz5mma113j7la7-python3.12-symbolic-12.16.2 \
  /nix/store/nmqf8pmhli543kv84hh90adqsb08lc0q-python3.12-symbolic-12.16.2-dist \
  /nix/store/azs6fzcg6i64bsfb6xri7p1i98j8vmkl-python3.13-symbolic-12.16.2 \
  /nix/store/gcad456fcxmx6hcilrxvbjydi29xg85d-python3.13-symbolic-12.16.2-dist
```
---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- blint
- blint.dist
- glitchtip
- glitchtip.tests.glitchtip
- python312Packages.symbolic
- python312Packages.symbolic.dist
- python313Packages.symbolic
- python313Packages.symbolic.dist

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- blint
- blint.dist
- glitchtip
- python312Packages.symbolic
- python312Packages.symbolic.dist
- python313Packages.symbolic
- python313Packages.symbolic.dist

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 6 packages built:

- blint
- blint.dist
- python312Packages.symbolic
- python312Packages.symbolic.dist
- python313Packages.symbolic
- python313Packages.symbolic.dist

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 6 packages built:

- blint
- blint.dist
- python312Packages.symbolic
- python312Packages.symbolic.dist
- python313Packages.symbolic
- python313Packages.symbolic.dist
