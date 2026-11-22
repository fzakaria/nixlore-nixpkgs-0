From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dethrace: 0.10.1 -> 0.11.0
Date: Sun, 22 Nov 2026 08:10:26 +0000
Message-ID: <591539.c7076354205@nixpkgs.nixlore.dev>
In-Reply-To: <591539@nixpkgs.nixlore.dev>
References: <591539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591539#issuecomment-7076354205
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 591539`
Commit: [`f1401f46b5eeba2780014be72bbeefcadea158fb`](https://github.com/NixOS/nixpkgs/commit/f1401f46b5eeba2780014be72bbeefcadea158fb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f1401f46b5eeba2780014be72bbeefcadea158fb..pull/591539/head))
Merge: [`00e9f30d1e3e3323fbb0986908efde6295c308f2`](https://github.com/NixOS/nixpkgs/commit/00e9f30d1e3e3323fbb0986908efde6295c308f2)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45001072714/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pg6m0by9nmlv8dc7y1vsbvski7s6ld7a-dethrace-0.11.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/a3ya867ag061wyjz0nm6w5v0lc6vck8m-dethrace-0.11.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- dethrace

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- dethrace
