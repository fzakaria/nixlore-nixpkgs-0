From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] muvm: 0.6.0 -> 0.7.0
Date: Tue, 20 Oct 2026 06:01:06 +0000
Message-ID: <574755.c6284506182@nixpkgs.nixlore.dev>
In-Reply-To: <574755@nixpkgs.nixlore.dev>
References: <574755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574755#issuecomment-6284506182
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 574755`
Commit: [`513ceedef27c840432d06103cb519cc06ab10904`](https://github.com/NixOS/nixpkgs/commit/513ceedef27c840432d06103cb519cc06ab10904) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/513ceedef27c840432d06103cb519cc06ab10904..pull/574755/head))
Merge: [`8665621477ff18c8c4ed1d3c9d241ad9b97b86af`](https://github.com/NixOS/nixpkgs/commit/8665621477ff18c8c4ed1d3c9d241ad9b97b86af)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39377550633/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nsasahj5m2lwdzqqz69i7784zpw69mgi-muvm-0.7.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/f5vygssplfg5jgcq0gj0glm7rfknly9c-muvm-0.7.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- muvm

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- muvm

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
