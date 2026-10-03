From: "Misaka13514" <Misaka13514@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fscan: 2.2.1 -> 2.2.2
Date: Sat, 03 Oct 2026 09:09:22 +0000
Message-ID: <568919.c5967555335@nixpkgs.nixlore.dev>
In-Reply-To: <568919@nixpkgs.nixlore.dev>
References: <568919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568919#issuecomment-5967555335
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d5406bd`](https://github.com/Defelo/nixpkgs-review-gha/commit/d5406bd898086f9664e811afd875cd573ad6f860))

Command: `nixpkgs-review pr 568919`
Commit: [`b90a5ab1f43eae64c789b4958fd28ff014a4f906`](https://github.com/NixOS/nixpkgs/commit/b90a5ab1f43eae64c789b4958fd28ff014a4f906) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b90a5ab1f43eae64c789b4958fd28ff014a4f906..pull/568919/head))
Merge: [`4705ca58bc3716e7b74adb69d7c08c4971a00838`](https://github.com/NixOS/nixpkgs/commit/4705ca58bc3716e7b74adb69d7c08c4971a00838)

Logs: https://github.com/Misaka13514/nixpkgs-review-gha/actions/runs/37111682473/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/rvi10nxb5c1j2pp9m05qi3anabmbl7mm-fscan-2.2.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/c6sr76lc0070jb4z2ga840dzkfm5j5jw-fscan-2.2.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/m60fac21wj6yr21vis7pipggy5bxc45a-fscan-2.2.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- fscan

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- fscan

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- fscan
