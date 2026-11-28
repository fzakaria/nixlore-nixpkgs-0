From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kimai: 2.72.0 -> 2.73.0
Date: Sat, 28 Nov 2026 03:02:08 +0000
Message-ID: <594402.c7232750980@nixpkgs.nixlore.dev>
In-Reply-To: <594402@nixpkgs.nixlore.dev>
References: <594402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594402#issuecomment-7232750980
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594402`
Commit: [`1aa2329e0f3243a16e3aab41e9e2b2f0f423a2bc`](https://github.com/NixOS/nixpkgs/commit/1aa2329e0f3243a16e3aab41e9e2b2f0f423a2bc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1aa2329e0f3243a16e3aab41e9e2b2f0f423a2bc..pull/594402/head))
Merge: [`bc396256c53f9c6170a37944fc0fe9440c54133f`](https://github.com/NixOS/nixpkgs/commit/bc396256c53f9c6170a37944fc0fe9440c54133f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46100235469/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2fq6d9f1nbjv6cixk7j6hfbhpp1wipza-kimai-2.73.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rdwjvikjf5rwx4lk4p03z1lm3rrhn197-kimai-2.73.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r8safwpmb8bffji6ycc5bmlapny3j3hh-kimai-2.73.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kimai

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kimai

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- kimai
