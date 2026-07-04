From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] esp-config: init at 0.7.0
Date: Sat, 04 Jul 2026 14:57:24 +0000
Message-ID: <538384.c4882567793@nixpkgs.nixlore.dev>
In-Reply-To: <538384@nixpkgs.nixlore.dev>
References: <538384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538384#issuecomment-4882567793
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`ac985e1`](https://github.com/Defelo/nixpkgs-review-gha/commit/ac985e1d141cc79d2534cb297b5a43c1fdf9493b))

Command: `nixpkgs-review pr 538384`
Commit: [`a65e01270f665847ea0154693b8432fc714cfdcc`](https://github.com/NixOS/nixpkgs/commit/a65e01270f665847ea0154693b8432fc714cfdcc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a65e01270f665847ea0154693b8432fc714cfdcc..pull/538384/head))
Merge: [`4c05138ee523efa4dc8ddeaa33d732e96df573f6`](https://github.com/NixOS/nixpkgs/commit/4c05138ee523efa4dc8ddeaa33d732e96df573f6)

Triggered by @Merded (41290484)
Logs: https://github.com/Merded/nixpkgs-review-gha/actions/runs/28709907195/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://merded.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    merded.cachix.org-1:PriR6GbCZkQDYVoQdrOCXQTwquDUUelaiBbYNDR7EX0=
  ' \
  /nix/store/s7n9v7lh0yxpi06g2n8wqfwmsmhvhy4j-esp-config-0.7.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://merded.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    merded.cachix.org-1:PriR6GbCZkQDYVoQdrOCXQTwquDUUelaiBbYNDR7EX0=
  ' \
  /nix/store/n6i1ic7wlcrfdj5ycx6c72wbzh81g3ip-esp-config-0.7.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://merded.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    merded.cachix.org-1:PriR6GbCZkQDYVoQdrOCXQTwquDUUelaiBbYNDR7EX0=
  ' \
  /nix/store/dlif9rdxsxj7ns49rnald3bkbx2rz00h-esp-config-0.7.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- esp-config

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- esp-config

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- esp-config
