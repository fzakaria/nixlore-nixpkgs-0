From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nushellPlugins.desktop_notifications: 0.115.0 -> 0.116.0
Date: Tue, 20 Oct 2026 23:47:00 +0000
Message-ID: <571758.c6304368415@nixpkgs.nixlore.dev>
In-Reply-To: <571758@nixpkgs.nixlore.dev>
References: <571758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571758#issuecomment-6304368415
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 571758`
Commit: [`e0027ec7bba27b10092f16bcaac07cada433d21e`](https://github.com/NixOS/nixpkgs/commit/e0027ec7bba27b10092f16bcaac07cada433d21e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e0027ec7bba27b10092f16bcaac07cada433d21e..pull/571758/head))
Merge: [`eeb257d40ac21ef960448bb8f52a50d36359885f`](https://github.com/NixOS/nixpkgs/commit/eeb257d40ac21ef960448bb8f52a50d36359885f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39516176509/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6d0d57hq76c1ngcxag6zp6klapnpqgl3-nu_plugin_desktop_notifications-0.116.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/slaiz5f25465l3y38jqbpnv72rmjmfg0-nu_plugin_desktop_notifications-0.116.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- nushellPlugins.desktop_notifications

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- nushellPlugins.desktop_notifications

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- nushellPlugins.desktop_notifications
