From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.redhat.vscode-yaml: 1.24.0 -> 1.25.0
Date: Tue, 20 Oct 2026 09:15:45 +0000
Message-ID: <573947.c6287631731@nixpkgs.nixlore.dev>
In-Reply-To: <573947@nixpkgs.nixlore.dev>
References: <573947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573947#issuecomment-6287631731
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 573947`
Commit: [`0d322c4f3432d1fdce9e6314c26b694d1197a57a`](https://github.com/NixOS/nixpkgs/commit/0d322c4f3432d1fdce9e6314c26b694d1197a57a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0d322c4f3432d1fdce9e6314c26b694d1197a57a..pull/573947/head))
Merge: [`d7795369bfd427a47f797dfe6a461b517753ce15`](https://github.com/NixOS/nixpkgs/commit/d7795369bfd427a47f797dfe6a461b517753ce15)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39398814307/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xsyds5imz9lcmp539dlg16lph4l4zh7r-vscode-extension-redhat-vscode-yaml-1.25.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z41zbxb4iynh2ircvzv9l2nbir5cgy6c-vscode-extension-redhat-vscode-yaml-1.25.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fm16ddx04pzwr6j1hfdwzx8lxnq8wjnw-vscode-extension-redhat-vscode-yaml-1.25.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.redhat.vscode-yaml

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.redhat.vscode-yaml

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- vscode-extensions.redhat.vscode-yaml
