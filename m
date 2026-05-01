From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yaziPlugins: update on 2026-04-30
Date: Fri, 01 May 2026 11:22:18 +0000
Message-ID: <515142.c4359056792@nixpkgs.nixlore.dev>
In-Reply-To: <515142@nixpkgs.nixlore.dev>
References: <515142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515142#issuecomment-4359056792
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 515142`
Commit: [`e50563e3e97bec5df1cab8e3951bdf1758c43846`](https://github.com/NixOS/nixpkgs/commit/e50563e3e97bec5df1cab8e3951bdf1758c43846) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e50563e3e97bec5df1cab8e3951bdf1758c43846..pull/515142/head))
Merge: [`a371959b30f7b017b690b1ed19e83561f1325e98`](https://github.com/NixOS/nixpkgs/commit/a371959b30f7b017b690b1ed19e83561f1325e98)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/25212430989

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-515142-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/mmlz5w85j2rk5mc4jjps3ls36mqx5fpr-clipboard.yazi-0-unstable-2026-04-24 \
  /nix/store/7iw9lf92mhnvlfnz15ddhv2jihpxvarj-full-border.yazi-25.2.26-unstable-2026-04-22
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-515142-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/q19bhy506cpxzrlkpj9lm42qh09qxwdf-clipboard.yazi-0-unstable-2026-04-24 \
  /nix/store/b5idzdx5xcnfmvyxjjay6p4rqkvgwdaz-full-border.yazi-25.2.26-unstable-2026-04-22
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-515142-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/lb2wmsz4axf673ngzy2zwffwqhwjqwis-clipboard.yazi-0-unstable-2026-04-24 \
  /nix/store/5ikw9bbvxwy3jkl3svwhj699izic7y1g-full-border.yazi-25.2.26-unstable-2026-04-22
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-515142-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/gq464j8rd5hvh27yh35x1jv74n10ygma-clipboard.yazi-0-unstable-2026-04-24 \
  /nix/store/22skyfd2mdnzq6s8zx7xga0zvagyj8va-full-border.yazi-25.2.26-unstable-2026-04-22
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- yaziPlugins.clipboard
- yaziPlugins.full-border

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- yaziPlugins.clipboard
- yaziPlugins.full-border

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- yaziPlugins.clipboard
- yaziPlugins.full-border

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- yaziPlugins.clipboard
- yaziPlugins.full-border
