From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wiki-js: 2.5.317 -> 3.6.1
Date: Thu, 26 Nov 2026 03:19:30 +0000
Message-ID: <593402.c7181610676@nixpkgs.nixlore.dev>
In-Reply-To: <593402@nixpkgs.nixlore.dev>
References: <593402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593402#issuecomment-7181610676
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 593402`
Commit: [`b09c34e6ed6cfcf032f31ed7e705873ae225c9e9`](https://github.com/NixOS/nixpkgs/commit/b09c34e6ed6cfcf032f31ed7e705873ae225c9e9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b09c34e6ed6cfcf032f31ed7e705873ae225c9e9..pull/593402/head))
Merge: [`494087192e9f563dc6d70868f79d3f5a8dd6a6e9`](https://github.com/NixOS/nixpkgs/commit/494087192e9f563dc6d70868f79d3f5a8dd6a6e9)

Triggered by @Merded (41290484)
Logs: https://github.com/Merded/nixpkgs-review-gha/actions/runs/45747109310/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://merded.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    merded.cachix.org-1:PriR6GbCZkQDYVoQdrOCXQTwquDUUelaiBbYNDR7EX0=
  ' \
  /nix/store/k8r71hswyqvfzlx4hy7sycfd70viphii-nixpkgs-manual-27.05 \
  /nix/store/101hcjlba518a5g2j3i7vs4liabjigz4-wiki-js-3.6.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://merded.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    merded.cachix.org-1:PriR6GbCZkQDYVoQdrOCXQTwquDUUelaiBbYNDR7EX0=
  ' \
  /nix/store/k2k6xij013z0jc3gbi41a8cwhi9yi8lw-wiki-js-3.6.1 \
  /nix/store/3lpqi0dcib1w40axv8zcirsbs3bwnz0m-nixpkgs-manual-27.05
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://merded.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    merded.cachix.org-1:PriR6GbCZkQDYVoQdrOCXQTwquDUUelaiBbYNDR7EX0=
  ' \
  /nix/store/c8kkp8yf60xsh1bnaglmpgjkkdqlg8ic-nixpkgs-manual-27.05 \
  /nix/store/bvdhb8sj5iw1qp78xzr3fxabsf65qrmy-wiki-js-3.6.1
```
---
### `x86_64-linux`
:fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test
:white_check_mark: 2 packages built:

- nixpkgs-manual
- wiki-js

---
### `aarch64-linux`
:fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test
:white_check_mark: 2 packages built:

- nixpkgs-manual
- wiki-js

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- nixpkgs-manual
- wiki-js
