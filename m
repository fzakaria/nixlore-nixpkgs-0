From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] radicle-artifact: init at 0.18.0
Date: Mon, 31 Aug 2026 06:53:55 +0000
Message-ID: <558257.c5474833776@nixpkgs.nixlore.dev>
In-Reply-To: <558257@nixpkgs.nixlore.dev>
References: <558257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558257#issuecomment-5474833776
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`68950db`](https://github.com/Defelo/nixpkgs-review-gha/commit/68950db703497056a47fa6b7fd7e54238638ca3f))

Command: `nixpkgs-review pr 558257`
Commit: [`4ea315705b0a0fc4da3c6f549cb91aea70849d62`](https://github.com/NixOS/nixpkgs/commit/4ea315705b0a0fc4da3c6f549cb91aea70849d62) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4ea315705b0a0fc4da3c6f549cb91aea70849d62..pull/558257/head))
Merge: [`9a0d7072a42033d502856efbdabc32363730937f`](https://github.com/NixOS/nixpkgs/commit/9a0d7072a42033d502856efbdabc32363730937f)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/33364969577/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/28djh5r2bijrrp8l2qrbihy41zl72gb2-radicle-artifact-0.18.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/sbbn77rjvbdvlxvc3rbihk8xxi153nkc-radicle-artifact-0.18.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/2zn56kr2bl6hi5h9zd250wmy5s5jf0i0-radicle-artifact-0.18.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- radicle-artifact

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- radicle-artifact

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- radicle-artifact
