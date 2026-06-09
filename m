From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steelix: refactor to wrap helix, fix missing themes and grammars
Date: Tue, 09 Jun 2026 13:50:38 +0000
Message-ID: <529840.c4660450238@nixpkgs.nixlore.dev>
In-Reply-To: <529840@nixpkgs.nixlore.dev>
References: <529840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529840#issuecomment-4660450238
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`04076f7`](https://github.com/Defelo/nixpkgs-review-gha/commit/04076f7df04b66831d730e9cb4f24e1664b6cb76))

Command: `nixpkgs-review pr 529840`
Commit: [`bc0e96193baaa6dba199396081a67bfb2b1082f3`](https://github.com/NixOS/nixpkgs/commit/bc0e96193baaa6dba199396081a67bfb2b1082f3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bc0e96193baaa6dba199396081a67bfb2b1082f3..pull/529840/head))
Merge: [`d317ebd2dbce2ec0f3c4851db9ba44062c26fbcc`](https://github.com/NixOS/nixpkgs/commit/d317ebd2dbce2ec0f3c4851db9ba44062c26fbcc)

Logs: https://github.com/aciceri/nixpkgs-review-gha/actions/runs/27209149145

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/if6g2p7k64lzxxp5bw3rn9szb3lrxg2a-steelix-0-unstable-2026-05-21
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/rzsvyn90i3b6icwww4wjms3znpiz1ca6-steelix-0-unstable-2026-05-21
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/arpmxzklhny6rhny93mpvjgjbbh433f9-steelix-0-unstable-2026-05-21
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/sz7xg37avwc7nxv2z1wycgiz052fmvki-steelix-0-unstable-2026-05-21
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- steelix

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- steelix

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- steelix

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- steelix
