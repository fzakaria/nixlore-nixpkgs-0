From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sentry-native: 0.17.6 -> 0.17.7
Date: Tue, 24 Nov 2026 20:35:54 +0000
Message-ID: <592538.c7143792576@nixpkgs.nixlore.dev>
In-Reply-To: <592538@nixpkgs.nixlore.dev>
References: <592538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592538#issuecomment-7143792576
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592538`
Commit: [`1a8d122ffa2c0084ab5ef51851a1b3834f5ec0f5`](https://github.com/NixOS/nixpkgs/commit/1a8d122ffa2c0084ab5ef51851a1b3834f5ec0f5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1a8d122ffa2c0084ab5ef51851a1b3834f5ec0f5..pull/592538/head))
Merge: [`a0c929766d4ea3fc4533be11bbbe569db534f638`](https://github.com/NixOS/nixpkgs/commit/a0c929766d4ea3fc4533be11bbbe569db534f638)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45481697897/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i289jxl1hgykzk0jh794ynvhxgvxb0c0-protonmail-bridge-gui-3.27.1 \
  /nix/store/g2lqqbx4npx0mhj28hg92ryd4zsj29a1-sentry-native-0.17.7
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jdqd0n5sb40j568d4ha2qxzqyd2ia89y-protonmail-bridge-gui-3.27.1 \
  /nix/store/r4il3j5nn3kaj21wyc8aaznj38759gvq-sentry-native-0.17.7
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- sentry-native
- protonmail-bridge-gui

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- sentry-native
- protonmail-bridge-gui
