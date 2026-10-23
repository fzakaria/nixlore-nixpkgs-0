From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tennix: 1.3.4 -> 1.3.5
Date: Fri, 23 Oct 2026 03:26:43 +0000
Message-ID: <558739.c6356650700@nixpkgs.nixlore.dev>
In-Reply-To: <558739@nixpkgs.nixlore.dev>
References: <558739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558739#issuecomment-6356650700
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 558739`
Commit: [`790c3145880351bc6abaf0e5458787a0c4c457ab`](https://github.com/NixOS/nixpkgs/commit/790c3145880351bc6abaf0e5458787a0c4c457ab) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/790c3145880351bc6abaf0e5458787a0c4c457ab..pull/558739/head))
Merge: [`01c8c06c04adbbda0a4fa513c8e9d2bf8d2aaf17`](https://github.com/NixOS/nixpkgs/commit/01c8c06c04adbbda0a4fa513c8e9d2bf8d2aaf17)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39894695269/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s125qhzfn2nhfblb1j8r4b4k12dxmpzl-tennix-1.3.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cq3bgxlj461052vww5wpl9fg328f886j-tennix-1.3.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- tennix

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- tennix

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
