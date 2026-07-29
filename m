From: "Misaka13514" <Misaka13514@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metasploit: 6.4.144 -> 6.4.146
Date: Wed, 29 Jul 2026 22:40:50 +0000
Message-ID: <547226.c5124113494@nixpkgs.nixlore.dev>
In-Reply-To: <547226@nixpkgs.nixlore.dev>
References: <547226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547226#issuecomment-5124113494
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d38b08f`](https://github.com/Defelo/nixpkgs-review-gha/commit/d38b08f110875ab5d71a2c3f9f316e7c28d16c40))

Command: `nixpkgs-review pr 547226`
Commit: [`a55e2185dd8ee0cd628034af14e45e37a4ef8148`](https://github.com/NixOS/nixpkgs/commit/a55e2185dd8ee0cd628034af14e45e37a4ef8148) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a55e2185dd8ee0cd628034af14e45e37a4ef8148..pull/547226/head))
Merge: [`c8c85ee5730e12fc1040cf17694d004d548f0f62`](https://github.com/NixOS/nixpkgs/commit/c8c85ee5730e12fc1040cf17694d004d548f0f62)

Logs: https://github.com/Misaka13514/nixpkgs-review-gha/actions/runs/30496173097/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/gaw7hrnyj1hy666pipb7m01fdh3yiv7z-armitage-1.0-unstable-2022-12-05 \
  /nix/store/nj2rh1skxr4k5qwl2cwc3fw90372vs6g-social-engineer-toolkit-8.0.3 \
  /nix/store/x5sl2x0c66bk31pxldk0ykq7zfa3jf5j-msfpc-1.4.5 \
  /nix/store/m2xd4aigaykg5yh7z8j8h2fdphkv54gp-metasploit-framework-6.4.146
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/97gvhp3jdmfs3ilmlzlrah1k1zmh918b-social-engineer-toolkit-8.0.3 \
  /nix/store/fwbm3f2xj100agcxkp6qyr4falizyqi1-armitage-1.0-unstable-2022-12-05 \
  /nix/store/z7g05zxq8llbi8v30qqhcs2ibd2k3765-msfpc-1.4.5 \
  /nix/store/vq0k185xnx14v0i3bjg0v757ag24iij2-metasploit-framework-6.4.146
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/z044sdlisqy854h22l30xz7qipkpk300-metasploit-framework-6.4.146 \
  /nix/store/xxg25sczy7jh6h7bqm3iqc5s8cc0sc8c-msfpc-1.4.5 \
  /nix/store/950x8chcrfwhq3z29a4xbkbcsjz27vgs-social-engineer-toolkit-8.0.3
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- armitage
- metasploit
- msfpc
- social-engineer-toolkit

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- armitage
- metasploit
- msfpc
- social-engineer-toolkit

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- armitage

  :white_check_mark: 3 packages built:

- metasploit
- msfpc
- social-engineer-toolkit
