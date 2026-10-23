From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] confy: 0.9.0 -> 0.9.2
Date: Fri, 23 Oct 2026 09:43:36 +0000
Message-ID: <554296.c6362071426@nixpkgs.nixlore.dev>
In-Reply-To: <554296@nixpkgs.nixlore.dev>
References: <554296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554296#issuecomment-6362071426
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 554296`
Commit: [`2cc36b5b6c3609e9bc46b5da45bd1e61ec4bf114`](https://github.com/NixOS/nixpkgs/commit/2cc36b5b6c3609e9bc46b5da45bd1e61ec4bf114) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2cc36b5b6c3609e9bc46b5da45bd1e61ec4bf114..pull/554296/head))
Merge: [`c09b2c37a1de29dc40b6cb40c9a5917c4156f9b9`](https://github.com/NixOS/nixpkgs/commit/c09b2c37a1de29dc40b6cb40c9a5917c4156f9b9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39932351486/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7f83p7izy4g6vlvlja1vfviyi169jwdk-confy-0.9.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9l5xbc8jjdx520ig74bz47irp67wpf8d-confy-0.9.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zb5zkv6k6kh27bh96r6bn8ids4lajp13-confy-0.9.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- confy

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- confy

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- confy
