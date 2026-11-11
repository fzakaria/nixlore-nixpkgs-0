From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reviewdog: 0.21.2 -> 0.21.3
Date: Wed, 11 Nov 2026 14:37:50 +0000
Message-ID: <584502.c6798720198@nixpkgs.nixlore.dev>
In-Reply-To: <584502@nixpkgs.nixlore.dev>
References: <584502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584502#issuecomment-6798720198
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 584502`
Commit: [`89058554e280f1c1d1df328b9910c42c9041aca6`](https://github.com/NixOS/nixpkgs/commit/89058554e280f1c1d1df328b9910c42c9041aca6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/89058554e280f1c1d1df328b9910c42c9041aca6..pull/584502/head))
Merge: [`b08bef44cbed419157a450cf58834f1ec2d49467`](https://github.com/NixOS/nixpkgs/commit/b08bef44cbed419157a450cf58834f1ec2d49467)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43038912082/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3pb35bmlzxx4d71qgq8jmhrb7k0v5b3r-reviewdog-0.21.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zgsq7cgm4mn5x4npma39a05hj92s35a4-reviewdog-0.21.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9rwgkilsqwj5bghnkhz3shwn3370762g-reviewdog-0.21.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- reviewdog

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- reviewdog

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- reviewdog
