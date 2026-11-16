From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] readium: 0.10.1 -> 0.11.0
Date: Mon, 16 Nov 2026 22:21:07 +0000
Message-ID: <589103.c6931134064@nixpkgs.nixlore.dev>
In-Reply-To: <589103@nixpkgs.nixlore.dev>
References: <589103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589103#issuecomment-6931134064
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589103`
Commit: [`cee697850cd918fe53cf1917694a96b4c77f5b74`](https://github.com/NixOS/nixpkgs/commit/cee697850cd918fe53cf1917694a96b4c77f5b74) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cee697850cd918fe53cf1917694a96b4c77f5b74..pull/589103/head))
Merge: [`57fdc4a110741785341fffbaa6f1e0a5881933f0`](https://github.com/NixOS/nixpkgs/commit/57fdc4a110741785341fffbaa6f1e0a5881933f0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43961558912/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4gsm5ij3gcxkckikjznrxhfg4h4ncwah-readium-0.11.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d83rydpb03g1gg03kqv5jgklhwl6dn6p-readium-0.11.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gwqgxfjaw835c1g0y56k7kznbfraskdq-readium-0.11.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- readium

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- readium

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- readium
