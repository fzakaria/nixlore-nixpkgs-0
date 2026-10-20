From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ossia-score: 3.8.2 -> 3.9.0
Date: Tue, 20 Oct 2026 05:51:14 +0000
Message-ID: <574679.c6284386397@nixpkgs.nixlore.dev>
In-Reply-To: <574679@nixpkgs.nixlore.dev>
References: <574679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574679#issuecomment-6284386397
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 574679`
Commit: [`2eefffcd5b307a3a5d5b1f94e83b06b3e771dc61`](https://github.com/NixOS/nixpkgs/commit/2eefffcd5b307a3a5d5b1f94e83b06b3e771dc61) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2eefffcd5b307a3a5d5b1f94e83b06b3e771dc61..pull/574679/head))
Merge: [`7ee6c0e0561d61d25e9e4204f5ee2c2985458c5a`](https://github.com/NixOS/nixpkgs/commit/7ee6c0e0561d61d25e9e4204f5ee2c2985458c5a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39374743593/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7ym6r1l7wn1lq1fl64lmi38qdqds1dwa-ossia-score-3.9.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7h3zl4ld9za54v8mwiabm5s65zz76xb8-ossia-score-3.9.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ossia-score

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ossia-score

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
