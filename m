From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] distrobox: 1.8.2.5 -> 1.8.2.6
Date: Mon, 30 Nov 2026 19:39:08 +0000
Message-ID: <595737.c7289730958@nixpkgs.nixlore.dev>
In-Reply-To: <595737@nixpkgs.nixlore.dev>
References: <595737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595737#issuecomment-7289730958
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595737`
Commit: [`2ace0e1e07a7bc4ab68cb3efd5cd6d77bcbab6ea`](https://github.com/NixOS/nixpkgs/commit/2ace0e1e07a7bc4ab68cb3efd5cd6d77bcbab6ea) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2ace0e1e07a7bc4ab68cb3efd5cd6d77bcbab6ea..pull/595737/head))
Merge: [`f835559a4c83400f52af621808d64039246febb5`](https://github.com/NixOS/nixpkgs/commit/f835559a4c83400f52af621808d64039246febb5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46496435003/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0rz00z8w8i85mb9q512siryma3p31150-apx-2.4.5 \
  /nix/store/8bx1sy3i9kbcq9rr1ms3f1fzmf8la3w3-boxbuddy-2.5.3 \
  /nix/store/fpi7if4pxxcp969i29bpkqdpcs9ahr8b-kontainer-1.6.2 \
  /nix/store/r6s6sr1xfcbrziyx4l065vvq4ipdfp4m-apx-gui-1.1.0 \
  /nix/store/6hsyl5yr93hzmpzzd1v781lpc8l0prvi-distrobox-1.8.2.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dgdr3v1i7jlfv23l0zml0x15cv2svlr9-boxbuddy-2.5.3 \
  /nix/store/72z98nydv1viz70yxv9sjj0i8mzhq0h4-distrobox-1.8.2.6 \
  /nix/store/jfv8wdgxiqrzji75dki0vfispkfbcxr3-apx-2.4.5 \
  /nix/store/ri2p9fcd3gqqcwmal8pvrmhvw9g478jd-kontainer-1.6.2 \
  /nix/store/bybjv29713mnpgdpy7884wlqvmdqdnbk-apx-gui-1.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- apx
- distrobox
- boxbuddy
- kontainer
- apx-gui

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- apx
- distrobox
- boxbuddy
- kontainer
- apx-gui
