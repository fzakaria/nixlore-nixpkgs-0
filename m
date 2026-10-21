From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bezel: 1.0.0 -> 1.1.0, nixos/bezel: init
Date: Wed, 21 Oct 2026 09:05:14 +0000
Message-ID: <534821.c6312226981@nixpkgs.nixlore.dev>
In-Reply-To: <534821@nixpkgs.nixlore.dev>
References: <534821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534821#issuecomment-6312226981
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 534821`
Commit: [`e2eef617b01a04f80da3cb3e1501afdf6acf8f00`](https://github.com/NixOS/nixpkgs/commit/e2eef617b01a04f80da3cb3e1501afdf6acf8f00) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e2eef617b01a04f80da3cb3e1501afdf6acf8f00..pull/534821/head))
Merge: [`a7af939bb34cd95a58acbed0003c97158983019a`](https://github.com/NixOS/nixpkgs/commit/a7af939bb34cd95a58acbed0003c97158983019a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39572635393/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bva4ydwfaigsp2538lr08sna5z62kp0s-bezel-1.1.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8s0alvnksrkrq7l6906h2jvpc16vwfa2-bezel-1.1.0
```
---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 1 package built:

- bezel

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 1 package built:

- bezel

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
