From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustdesk-flutter: fix build by pinning to ffmpeg_7
Date: Fri, 14 Nov 2025 18:39:08 +0000
Message-ID: <461661.c3534077902@nixpkgs.nixlore.dev>
In-Reply-To: <461661@nixpkgs.nixlore.dev>
References: <461661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461661#issuecomment-3534077902
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 461661`
Commit: [`45667c9df233b49115c7aca6bd8c68b2a46a6037`](https://github.com/NixOS/nixpkgs/commit/45667c9df233b49115c7aca6bd8c68b2a46a6037) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/45667c9df233b49115c7aca6bd8c68b2a46a6037..pull/461661/head))
Merge: [`5857ceb04e21ec0448e30f4d2da0c217d0ed6316`](https://github.com/NixOS/nixpkgs/commit/5857ceb04e21ec0448e30f4d2da0c217d0ed6316)

Logs: https://github.com/gepbird/nixpkgs-review-gha/actions/runs/19373679906

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-461661-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/mys30xwlfv14qhwhwbrm1dfrvrf6f8w2-rustdesk-1.4.3 \
  /nix/store/jcdijq8xbyamssmwsm36pdnlrcwxqqjj-rustdesk-1.4.3-debug \
  /nix/store/9wqh4biavlzbz548dsjvkajf03zkj4aw-rustdesk-1.4.3-pubcache
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-461661-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/08p59iy5chcsgh9m4pswf8agfb2wqki9-rustdesk-1.4.3 \
  /nix/store/51zpik5c9ma9ilydr40nln3m3cd5f912-rustdesk-1.4.3-debug \
  /nix/store/fmwa344n1i8dmmw7l9vl3q83gqds0l9p-rustdesk-1.4.3-pubcache
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- rustdesk-flutter
- rustdesk-flutter.debug
- rustdesk-flutter.pubcache

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- rustdesk-flutter
- rustdesk-flutter.debug
- rustdesk-flutter.pubcache

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
