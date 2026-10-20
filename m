From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kimai: 2.67.0 -> 2.70.2
Date: Tue, 20 Oct 2026 15:01:02 +0000
Message-ID: <572979.c6293943310@nixpkgs.nixlore.dev>
In-Reply-To: <572979@nixpkgs.nixlore.dev>
References: <572979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572979#issuecomment-6293943310
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 572979`
Commit: [`14dc72fff8e93c340554dab79b7bdf66ddb33220`](https://github.com/NixOS/nixpkgs/commit/14dc72fff8e93c340554dab79b7bdf66ddb33220) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/14dc72fff8e93c340554dab79b7bdf66ddb33220..pull/572979/head))
Merge: [`fce4d9d40629619e8927ac3eefca587d24ff4604`](https://github.com/NixOS/nixpkgs/commit/fce4d9d40629619e8927ac3eefca587d24ff4604)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39442707044/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d621061397ax4al411bzw0wzng0hxwyd-kimai-2.69.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qjlp11nf7jcgxni6848vb9ahhz90wirg-kimai-2.69.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x384zbqry53jjsvhzpqy1lajdgs5adj2-kimai-2.69.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kimai

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kimai

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- kimai
