From: "Misaka13514" <Misaka13514@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nuclei: remove obsolete ldflags entry
Date: Sun, 23 Aug 2026 09:00:15 +0000
Message-ID: <555676.c5385187183@nixpkgs.nixlore.dev>
In-Reply-To: <555676@nixpkgs.nixlore.dev>
References: <555676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555676#issuecomment-5385187183
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0d7e614`](https://github.com/Defelo/nixpkgs-review-gha/commit/0d7e614b5286627eae0066a4f4e6a4a3bd2555f3))

Command: `nixpkgs-review pr 555676`
Commit: [`520a0c08e92f7bc65c14953366ecd9b21df5f632`](https://github.com/NixOS/nixpkgs/commit/520a0c08e92f7bc65c14953366ecd9b21df5f632) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/520a0c08e92f7bc65c14953366ecd9b21df5f632..pull/555676/head))
Merge: [`878f8e273c3ee4e7afa474f9c72be29553a366f0`](https://github.com/NixOS/nixpkgs/commit/878f8e273c3ee4e7afa474f9c72be29553a366f0)

Logs: https://github.com/Misaka13514/nixpkgs-review-gha/actions/runs/32629418227/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/bkzqx5bmpl7fmxl41qn9f9gxhvg5v90s-nuclei-3.11.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/zsarbkhhn4b4pp40rcvdcpbfiikr83d9-nuclei-3.11.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/cnnnbxkliwdx3ifagas9ffdksnmskwv1-nuclei-3.11.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- nuclei

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- nuclei

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- nuclei
