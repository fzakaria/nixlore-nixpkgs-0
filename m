From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscodium: 1.104.16282 -> 1.104.36664
Date: Mon, 06 Oct 2025 19:01:15 +0000
Message-ID: <449203.c3373423567@nixpkgs.nixlore.dev>
In-Reply-To: <449203@nixpkgs.nixlore.dev>
References: <449203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449203#issuecomment-3373423567
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 449203`
Commit: [`e859ed8edead2ecd8832ab81bd19f595502dbd07`](https://github.com/NixOS/nixpkgs/commit/e859ed8edead2ecd8832ab81bd19f595502dbd07) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e859ed8edead2ecd8832ab81bd19f595502dbd07..pull/449203/head))
Merge: [`58620ab866f4ddb5d99da60b0fcbda68f393bc25`](https://github.com/NixOS/nixpkgs/commit/58620ab866f4ddb5d99da60b0fcbda68f393bc25)

Logs: https://github.com/acid-bong/nixpkgs-review-gha/actions/runs/18290506501

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-449203-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/k0jfjcrzca86c06bxwh4rdsc59vg195d-vscode-langservers-extracted-4.10.0 \
  /nix/store/7l7sdr24yv6h872g5d5ndwl0a8mdd6gd-codium-1.104.36664 \
  /nix/store/mvqm2yjdis01g21qyl4h4afh6r6mhy30-vscodium-1.104.36664
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-449203-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/5pvcbripw55bq1mqijhi4h8aif8m2z8a-vscode-langservers-extracted-4.10.0 \
  /nix/store/dw4rsp2x0mmjqb51h9nwrkcp3y2z6il6-vscodium-1.104.36664 \
  /nix/store/y47mvr2na1y3rc6cn0v71iw5jm62hq9x-codium-1.104.36664
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-449203-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/4nd2gk1bh3yxrnyc9yi9zjjqahfckapm-vscode-langservers-extracted-4.10.0 \
  /nix/store/51k8a899cf87wwic3mdzmikdaijgjiq9-vscodium-1.104.36664
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-449203-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/q90r4iic2pcwymgzkna8zlwn76nx19m8-vscode-langservers-extracted-4.10.0 \
  /nix/store/srkxgfcpcvx3ai5ypyc2rs76m4khjjsy-vscodium-1.104.36664
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- vscode-langservers-extracted
- vscodium
- vscodium-fhs

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- vscode-langservers-extracted
- vscodium
- vscodium-fhs

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- vscode-langservers-extracted
- vscodium

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- vscode-langservers-extracted
- vscodium
