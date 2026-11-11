From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vsce: 4.0.0 -> 4.1.1
Date: Wed, 11 Nov 2026 14:28:41 +0000
Message-ID: <584609.c6798508863@nixpkgs.nixlore.dev>
In-Reply-To: <584609@nixpkgs.nixlore.dev>
References: <584609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584609#issuecomment-6798508863
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 584609`
Commit: [`220a1a52fe148c69f7f25f90adb9741053c1b69b`](https://github.com/NixOS/nixpkgs/commit/220a1a52fe148c69f7f25f90adb9741053c1b69b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/220a1a52fe148c69f7f25f90adb9741053c1b69b..pull/584609/head))
Merge: [`501697712b3705d83cdb5f1f1cbfedc591a8f473`](https://github.com/NixOS/nixpkgs/commit/501697712b3705d83cdb5f1f1cbfedc591a8f473)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43037038141/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2w53nbk15q6bnbpw32vlii0lryzhk6zm-vsce-4.1.0 \
  /nix/store/3qds49kqgqv0r4ngndz4jh4fhixqrdwg-vscode-extension-gemini-cli-vscode-ide-companion-0.47.0 \
  /nix/store/4y4kn2jr58kz1kz23z2h95hk86lapl11-vscode-extension-chrischinchilla-vscode-pandoc-0.7.3 \
  /nix/store/v34c46sys84yzg0ngrk7bjmsxfik4mw2-vscode-extension-vscode-js-profile-table-1.0.10 \
  /nix/store/8kn8jyvns6fzanpib4ag8bir6n5aasan-vscode-extension-superbol-studio-oss-1.0.0 \
  /nix/store/w6v8xd1r2zfx9m90zl8hpc8m89754ah0-vscode-extension-vscode-icons-12.15.0 \
  /nix/store/958nh7jdq4cq64q0j19d72mn9j3hy00m-vscode-extension-vscode-js-debug-companion-1.1.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wbbrqan0p7hpzjcmcmhpj6gzhjmphfma-vscode-extension-chrischinchilla-vscode-pandoc-0.7.3 \
  /nix/store/af8zln16dvpdyj04pshxpkyavfm08d1n-vscode-extension-vscode-js-profile-table-1.0.10 \
  /nix/store/hiqppbbl180bqr8n4l5iq6kckx6xgqi6-vscode-extension-gemini-cli-vscode-ide-companion-0.47.0 \
  /nix/store/al0p9n8pfp3yick32n4iy8mbh7fxmn8c-vscode-extension-superbol-studio-oss-1.0.0 \
  /nix/store/mayqz2ac1j2scklddn2j9mi1xjgyvrg8-vsce-4.1.0 \
  /nix/store/3yb16ccbn3rhyf8aydb2d6m40bv0qjq9-vscode-extension-vscode-icons-12.15.0 \
  /nix/store/g7znw29ah518lqz3bp1n64vyhaclf8zi-vscode-extension-vscode-js-debug-companion-1.1.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rwpx7kdgs6v2wsap51kki04y8hrci1sy-vsce-4.1.0 \
  /nix/store/9kiiikhs8szspspb716yafdvjqpfbz3d-vscode-extension-vscode-js-debug-companion-1.1.3 \
  /nix/store/mzilvbj77vpf9wg79jjfaf8mijkgj0bw-vscode-extension-chrischinchilla-vscode-pandoc-0.7.3 \
  /nix/store/a16zy505cl8rafbigxx65rg09ckgza1j-vscode-extension-vscode-js-profile-table-1.0.10 \
  /nix/store/wm08mkn6ykglsczl52iykw9f26x92gj6-vscode-extension-vscode-icons-12.15.0 \
  /nix/store/89gb23zwhkqqhi5cxmrbhkprrdv7zlms-vscode-extension-gemini-cli-vscode-ide-companion-0.47.0 \
  /nix/store/bdnxy0cczq6hc15265rv162m5f6s277m-vscode-extension-superbol-studio-oss-1.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- vsce
- vscode-extensions.ms-vscode.js-debug-companion
- vscode-extensions.ms-vscode.vscode-js-profile-table
- vscode-extensions.Google.gemini-cli-vscode-ide-companion
- vscode-extensions.vscode-icons-team.vscode-icons
- vscode-extensions.chrischinchilla.vscode-pandoc
- vscode-extensions.ocamlpro.superbol

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- vsce
- vscode-extensions.ms-vscode.js-debug-companion
- vscode-extensions.ms-vscode.vscode-js-profile-table
- vscode-extensions.Google.gemini-cli-vscode-ide-companion
- vscode-extensions.vscode-icons-team.vscode-icons
- vscode-extensions.chrischinchilla.vscode-pandoc
- vscode-extensions.ocamlpro.superbol

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 7 packages built:

- vsce
- vscode-extensions.Google.gemini-cli-vscode-ide-companion
- vscode-extensions.chrischinchilla.vscode-pandoc
- vscode-extensions.ms-vscode.js-debug-companion
- vscode-extensions.ms-vscode.vscode-js-profile-table
- vscode-extensions.ocamlpro.superbol
- vscode-extensions.vscode-icons-team.vscode-icons
