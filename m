From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wails: 2.17.0 -> 3.1.0
Date: Mon, 16 Nov 2026 23:43:25 +0000
Message-ID: <588742.c6932832201@nixpkgs.nixlore.dev>
In-Reply-To: <588742@nixpkgs.nixlore.dev>
References: <588742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588742#issuecomment-6932832201
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 588742`
Commit: [`50863e3a7795382f0307a061fbbaa5bf87221f7a`](https://github.com/NixOS/nixpkgs/commit/50863e3a7795382f0307a061fbbaa5bf87221f7a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/50863e3a7795382f0307a061fbbaa5bf87221f7a..pull/588742/head))
Merge: [`f01f425b8f5124befa4efc58e02ce940f89dab51`](https://github.com/NixOS/nixpkgs/commit/f01f425b8f5124befa4efc58e02ce940f89dab51)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43980292489/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j4yhh6v629fcgziz9d92cgphl7i0gvks-satisfactorymodmanager-3.1.0 \
  /nix/store/i8cc0ylir41qfr18msb4rhvm3ijj7lqn-spotiflac-7.2.2 \
  /nix/store/0v2q2s4lp58qliqa7d042v9jw65z1pi9-wails-3.1.0 \
  /nix/store/f1mby6v3ff3kghz8qsyl4pwa5p1i9zcw-tiny-rdm-1.2.7
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7x3fv7rdxizdhd4rala8hnrs8dqmh7wr-tiny-rdm-1.2.7 \
  /nix/store/r3lz277xwddsixg4ds5kjqy82s6h9hqi-wails-3.1.0 \
  /nix/store/w58vl31xkkz0dcvy898nj7kdnypps4sm-satisfactorymodmanager-3.1.0 \
  /nix/store/w0x43r5h3pbm066vbx8hi647d38jlp50-spotiflac-7.2.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ipp388r7jfw0dya1kyqd3xhsgs4q9yr1-wails-3.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- spotiflac
- wails
- satisfactorymodmanager
- tiny-rdm

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- spotiflac
- wails
- satisfactorymodmanager
- tiny-rdm

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- wails
