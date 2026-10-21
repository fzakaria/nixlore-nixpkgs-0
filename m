From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] affected: init at 1.0.0
Date: Wed, 21 Oct 2026 00:56:48 +0000
Message-ID: <505068.c6305300641@nixpkgs.nixlore.dev>
In-Reply-To: <505068@nixpkgs.nixlore.dev>
References: <505068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505068#issuecomment-6305300641
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 505068`
Commit: [`1134350682635277f9c171e89465651e778c1b84`](https://github.com/NixOS/nixpkgs/commit/1134350682635277f9c171e89465651e778c1b84) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1134350682635277f9c171e89465651e778c1b84..pull/505068/head))
Merge: [`661ca4de40ac75cdb29dd37fead2f30d8a487681`](https://github.com/NixOS/nixpkgs/commit/661ca4de40ac75cdb29dd37fead2f30d8a487681)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39523724992/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wm0f3x85sxcczczknhz7xrivg5g2j2n9-affected-1.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xx4yfw2srny9g8qr9kp1fzl89f53zll6-affected-1.0.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3prc8gc767b0c0npw60vkyhf25bqcc4v-affected-1.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- affected

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- affected

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- affected
