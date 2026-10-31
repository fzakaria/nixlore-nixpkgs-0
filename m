From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devpi-client: 7.2.1 -> 7.4.0
Date: Sat, 31 Oct 2026 05:09:26 +0000
Message-ID: <517910.c6539397572@nixpkgs.nixlore.dev>
In-Reply-To: <517910@nixpkgs.nixlore.dev>
References: <517910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517910#issuecomment-6539397572
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 517910 --eval local`
Commit: [`67d32f6e8adb7eded417343e520d6ea96ba1a934`](https://github.com/NixOS/nixpkgs/commit/67d32f6e8adb7eded417343e520d6ea96ba1a934) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/67d32f6e8adb7eded417343e520d6ea96ba1a934..pull/517910/head))
Merge: [`328e0c7f3d8d8b750ab8e8f833a828cf8e92ee7c`](https://github.com/NixOS/nixpkgs/commit/328e0c7f3d8d8b750ab8e8f833a828cf8e92ee7c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41170526934/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/051z95w9r9nkcp66lblnrw06incmvg34-devpi-client-7.3.0-dist \
  /nix/store/vancz1w7c5q190ddyvxm84pfj93y4fy6-devpi-client-7.3.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ymb9ic1h5mb6rnnz632rnh7psy8yvwad-devpi-client-7.3.0 \
  /nix/store/pd3vfhjv288ll0ih9wdld1b51wx8am91-devpi-client-7.3.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ggfl2wf4b48jqfr921yghs4lzinh0rj5-devpi-client-7.3.0 \
  /nix/store/qap01s1vpdvbs61ilcbi9am1r8wmanx2-devpi-client-7.3.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- devpi-client

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- devpi-client

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- devpi-client
