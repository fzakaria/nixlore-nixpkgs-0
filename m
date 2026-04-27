From: "Misaka13514" <Misaka13514@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] subfinder: 2.13.0 -> 2.14.0
Date: Mon, 27 Apr 2026 03:55:20 +0000
Message-ID: <513854.c4324009522@nixpkgs.nixlore.dev>
In-Reply-To: <513854@nixpkgs.nixlore.dev>
References: <513854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513854#issuecomment-4324009522
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 513854`
Commit: [`e32e95a90b25d25e780745e1f6fb8ab090b05ccf`](https://github.com/NixOS/nixpkgs/commit/e32e95a90b25d25e780745e1f6fb8ab090b05ccf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e32e95a90b25d25e780745e1f6fb8ab090b05ccf..pull/513854/head))
Merge: [`0653a305b786a4e1761787238a05de925a23e979`](https://github.com/NixOS/nixpkgs/commit/0653a305b786a4e1761787238a05de925a23e979)

Logs: https://github.com/Misaka13514/nixpkgs-review-gha/actions/runs/24975559243

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-513854-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/zijy8ha92qqmr94fxwdgl6hvkzjzxa3k-easyeasm-1.0.6 \
  /nix/store/2p4z8svs0iivrhrxdp0392bxihbcq4vy-subfinder-2.14.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-513854-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/qppdskbf9sa5922i1prnrvni7bsihh2l-easyeasm-1.0.6 \
  /nix/store/pzhaddm2xikb3bba57013ykclfjr1rik-subfinder-2.14.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-513854-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/ajzgqf7hk1ckxcaxa6ik7y1s250b3mfq-easyeasm-1.0.6 \
  /nix/store/clihcc9gsgdif4i65j6l7nfipyn7xys2-subfinder-2.14.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-513854-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/cz8czkg36ikxp5hw4yk1wv19kwsvr1ps-easyeasm-1.0.6 \
  /nix/store/wm5f77iq4psw65phsfd7fnz0sqr5aq8x-subfinder-2.14.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- easyeasm
- subfinder

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- easyeasm
- subfinder

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- easyeasm
- subfinder

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- easyeasm
- subfinder
