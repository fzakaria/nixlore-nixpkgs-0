From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resolvematrix: 1.5.0 -> 1.6.0
Date: Mon, 30 Nov 2026 13:29:45 +0000
Message-ID: <595553.c7279927564@nixpkgs.nixlore.dev>
In-Reply-To: <595553@nixpkgs.nixlore.dev>
References: <595553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595553#issuecomment-7279927564
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595553`
Commit: [`4a7a7f5290c98e6bb5599f97bb7dfba992a8d575`](https://github.com/NixOS/nixpkgs/commit/4a7a7f5290c98e6bb5599f97bb7dfba992a8d575) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4a7a7f5290c98e6bb5599f97bb7dfba992a8d575..pull/595553/head))
Merge: [`262f6f50de5478fe08d63602406c3b507bb8bdc0`](https://github.com/NixOS/nixpkgs/commit/262f6f50de5478fe08d63602406c3b507bb8bdc0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46427270853/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1pzip22alf7z0pl2vmnhhmg4kpa8hd4m-resolvematrix-1.6.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/36a27ijngfpalpm1f0zviry1vm62cn0m-resolvematrix-1.6.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7vn0wjw9c0ziv25w17s95bxp8flpanng-resolvematrix-1.6.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- resolvematrix

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- resolvematrix

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- resolvematrix
