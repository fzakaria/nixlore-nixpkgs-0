From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lcm: 1.5.2 -> 1.5.3
Date: Thu, 22 Oct 2026 02:03:06 +0000
Message-ID: <566657.c6330900418@nixpkgs.nixlore.dev>
In-Reply-To: <566657@nixpkgs.nixlore.dev>
References: <566657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566657#issuecomment-6330900418
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 566657`
Commit: [`568a40c3992f5298309382830bafabdbf9962312`](https://github.com/NixOS/nixpkgs/commit/568a40c3992f5298309382830bafabdbf9962312) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/568a40c3992f5298309382830bafabdbf9962312..pull/566657/head))
Merge: [`db794d8ca18f3101bdf1a455865aa144684a9703`](https://github.com/NixOS/nixpkgs/commit/db794d8ca18f3101bdf1a455865aa144684a9703)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39708819651/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n17c058l2xg5jamnq1c7fknysz6rs8df-lcm-1.5.3-dev \
  /nix/store/1616hhs00zxik3qc38ldw99kp4d7nxa5-lcm-1.5.3-man \
  /nix/store/g2zbja3km5wv758qjfqh01i385qjw6ya-lcm-1.5.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r4d34g54a28q0z6wy0qn3895sfbawiy5-lcm-1.5.3 \
  /nix/store/nssq8ws478j5arz2jviacf6fimy6fgq3-lcm-1.5.3-dev \
  /nix/store/2964g0fvvs9pmaxz958fnixidbzs6ddj-lcm-1.5.3-man
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- lcm

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- lcm

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
