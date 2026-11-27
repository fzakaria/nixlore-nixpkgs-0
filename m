From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adscan: 14.0.0 -> 15.0.0
Date: Fri, 27 Nov 2026 11:54:33 +0000
Message-ID: <594049.c7217614457@nixpkgs.nixlore.dev>
In-Reply-To: <594049@nixpkgs.nixlore.dev>
References: <594049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594049#issuecomment-7217614457
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594049`
Commit: [`46989f124509e191c48ea329098a18fc5665d1b3`](https://github.com/NixOS/nixpkgs/commit/46989f124509e191c48ea329098a18fc5665d1b3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/46989f124509e191c48ea329098a18fc5665d1b3..pull/594049/head))
Merge: [`c6a153ab3b543b993fd74bbac1257ef13e4b0263`](https://github.com/NixOS/nixpkgs/commit/c6a153ab3b543b993fd74bbac1257ef13e4b0263)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45993978938/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vqabjm3hf4dgjvw6aicc326v0xlcnz99-adscan-15.0.0 \
  /nix/store/dkxrp1fh8dva2nv889rlrnq4ry69jr49-adscan-15.0.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j6yqpfqnc79xgcrjcknfvkbkkdny1y64-adscan-15.0.0 \
  /nix/store/xsdy4bg8y7ysfs354d7bjr2kbpiylgzr-adscan-15.0.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- adscan

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- adscan
