From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slack: 4.51.180 -> 4.53.287
Date: Wed, 04 Nov 2026 08:33:17 +0000
Message-ID: <557737.c6626366336@nixpkgs.nixlore.dev>
In-Reply-To: <557737@nixpkgs.nixlore.dev>
References: <557737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557737#issuecomment-6626366336
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 557737`
Commit: [`d48fbd46197a3c5ba94ffb117338965c5e8abd26`](https://github.com/NixOS/nixpkgs/commit/d48fbd46197a3c5ba94ffb117338965c5e8abd26) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d48fbd46197a3c5ba94ffb117338965c5e8abd26..pull/557737/head))
Merge: [`f2644fd4095fabf5ad0b187afbda0d4c00dcaaa2`](https://github.com/NixOS/nixpkgs/commit/f2644fd4095fabf5ad0b187afbda0d4c00dcaaa2)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41799157927/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3cvkjy6x16cdpqxyqn7xji4b5n6vrgvi-slack-4.53.276
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i6lhjvd3jz1xxqvp4m2i9jx6w61gxnl6-slack-4.53.276
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- slack

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- slack
