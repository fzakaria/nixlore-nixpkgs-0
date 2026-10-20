From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vassal: 3.7.28 -> 3.7.29
Date: Tue, 20 Oct 2026 10:55:19 +0000
Message-ID: <573828.c6289282869@nixpkgs.nixlore.dev>
In-Reply-To: <573828@nixpkgs.nixlore.dev>
References: <573828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573828#issuecomment-6289282869
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 573828`
Commit: [`f189260b9d98a796f8e335d80b213ede41327b71`](https://github.com/NixOS/nixpkgs/commit/f189260b9d98a796f8e335d80b213ede41327b71) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f189260b9d98a796f8e335d80b213ede41327b71..pull/573828/head))
Merge: [`66d93861c1de08ad8e3d0bb0aefcb164a4e948ee`](https://github.com/NixOS/nixpkgs/commit/66d93861c1de08ad8e3d0bb0aefcb164a4e948ee)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39410098540/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8xyljrzp66fq3q3vcl7d3lj77fjx61zd-VASSAL-3.7.29
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i906y7p3blr1w6gnskh6i6gfmibalrrl-VASSAL-3.7.29
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/flglvf1g9jqysy6ldw251a4zq07qf284-VASSAL-3.7.29
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vassal

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vassal

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- vassal
