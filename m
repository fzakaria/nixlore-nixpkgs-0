From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ramparts: init at 0.8.10
Date: Tue, 20 Oct 2026 02:53:36 +0000
Message-ID: <429493.c6282226870@nixpkgs.nixlore.dev>
In-Reply-To: <429493@nixpkgs.nixlore.dev>
References: <429493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429493#issuecomment-6282226870
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 429493`
Commit: [`b648e66939f237eb7000580488698906380f484f`](https://github.com/NixOS/nixpkgs/commit/b648e66939f237eb7000580488698906380f484f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b648e66939f237eb7000580488698906380f484f..pull/429493/head))
Merge: [`f7b4180498cea36a53473656e61b2fe9da5f10b7`](https://github.com/NixOS/nixpkgs/commit/f7b4180498cea36a53473656e61b2fe9da5f10b7)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39359383237/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/34ni5g7nipcbwrb2qsnhv3krpsk0yp6p-ramparts-0.8.10
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fbfniq4blrik3cdn6dpi11h6g3cyfbmn-ramparts-0.8.10
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lxkqxlq00qr7kba74y9gca5aw7jh5arz-ramparts-0.8.10
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ramparts

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ramparts

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- ramparts
