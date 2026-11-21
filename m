From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conpass: 0.3.0 -> 0.3.1
Date: Sat, 21 Nov 2026 22:36:33 +0000
Message-ID: <591211.c7070300769@nixpkgs.nixlore.dev>
In-Reply-To: <591211@nixpkgs.nixlore.dev>
References: <591211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591211#issuecomment-7070300769
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 591211`
Commit: [`1424d6b6adafa2b93e8e036ce40e03f5083b20a6`](https://github.com/NixOS/nixpkgs/commit/1424d6b6adafa2b93e8e036ce40e03f5083b20a6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1424d6b6adafa2b93e8e036ce40e03f5083b20a6..pull/591211/head))
Merge: [`bd338858a538b03c04eede0744dc981903b218d4`](https://github.com/NixOS/nixpkgs/commit/bd338858a538b03c04eede0744dc981903b218d4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44956700703/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/iqqvqb7sicygpyv0qvcpqvn1xv9x9zsp-conpass-0.3.1-dist \
  /nix/store/swdd6ij9z0zsnb72imc9ywpd211a6mzk-conpass-0.3.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l7ksd67k5fi9npzsvkhhypv07ns19vb6-conpass-0.3.1-dist \
  /nix/store/hihwxj6fwsi1g9qnfcrk711xr9kqjjia-conpass-0.3.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x4yrf74rkx59hz5hrkbch4sdw5d2yv7v-conpass-0.3.1 \
  /nix/store/c2ri7alkgfh66v46d0dgjgk5lmlfxd61-conpass-0.3.1-dist
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- conpass

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- conpass

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- conpass
