From: "Misaka13514" <Misaka13514@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metasploit: 6.4.128 -> 6.4.130
Date: Thu, 30 Apr 2026 09:08:48 +0000
Message-ID: <514951.c4351155320@nixpkgs.nixlore.dev>
In-Reply-To: <514951@nixpkgs.nixlore.dev>
References: <514951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514951#issuecomment-4351155320
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 514951`
Commit: [`aeb63ecb6b7d347f7e6b46a785d66fac4fa34208`](https://github.com/NixOS/nixpkgs/commit/aeb63ecb6b7d347f7e6b46a785d66fac4fa34208) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/aeb63ecb6b7d347f7e6b46a785d66fac4fa34208..pull/514951/head))
Merge: [`57458ebd49d2fec30e2019420d8b516437d96d0e`](https://github.com/NixOS/nixpkgs/commit/57458ebd49d2fec30e2019420d8b516437d96d0e)

Logs: https://github.com/Misaka13514/nixpkgs-review-gha/actions/runs/25153681941

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-514951-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/a91iwqjzd61byxvhbhzn927m1vm7i2sa-armitage-unstable-2022-12-05 \
  /nix/store/spaqc0j9yjc54hpjv38shdi64kbg6z27-metasploit-framework-6.4.130 \
  /nix/store/cy28jd402fzqacisf23vv7yzjpqw75h2-msfpc-1.4.5 \
  /nix/store/wqxb797sqzv9f4i1yqy7wa869mll8n8y-social-engineer-toolkit-8.0.3
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-514951-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/kg1419zwkp7zvx7r4876skbi1wab0pzd-armitage-unstable-2022-12-05 \
  /nix/store/vxvzj864kwhlm4lgxjj6d0nf5b1yw9z9-metasploit-framework-6.4.130 \
  /nix/store/qhs6g19sp0kky2w9kvj8m8yb0c2d8cnf-msfpc-1.4.5 \
  /nix/store/35n30g9h7rq6m7bkz9bjiw9zykgpacvb-social-engineer-toolkit-8.0.3
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-514951-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/dz03qxl0r4f0w07biw85nbsx46pv0hq7-armitage-unstable-2022-12-05 \
  /nix/store/gn39ysfjw4nq1m0lbjf6zfyfs2zs76gk-metasploit-framework-6.4.130 \
  /nix/store/g9c59w3kaqsyqxzjz7v61kzv9nh538xb-msfpc-1.4.5 \
  /nix/store/ibrgbm5sy6c69hrhiwhshh2bkhzll4qa-social-engineer-toolkit-8.0.3
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-514951-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/65bis5km5nizgm0lg7clnr35nxrlxp05-armitage-unstable-2022-12-05 \
  /nix/store/6hrjmi10p3kb0hzzvsiqmsc3fww5gn7q-metasploit-framework-6.4.130 \
  /nix/store/p9ca2arldj6sp89b2xjyxqq7vcmp7dfw-msfpc-1.4.5 \
  /nix/store/80pgpmp77h7iv509f76j93ivyrdiv1ci-social-engineer-toolkit-8.0.3
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- armitage
- metasploit
- msfpc
- social-engineer-toolkit

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- armitage
- metasploit
- msfpc
- social-engineer-toolkit

---
### `x86_64-darwin` (sandbox = false)

  :white_check_mark: 4 packages built:

- armitage
- metasploit
- msfpc
- social-engineer-toolkit

---
### `aarch64-darwin` (sandbox = false)

  :white_check_mark: 4 packages built:

- armitage
- metasploit
- msfpc
- social-engineer-toolkit
