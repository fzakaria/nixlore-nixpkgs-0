From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] html2pdf: 0.9.1 -> 0.10.1
Date: Sat, 21 Nov 2026 21:55:34 +0000
Message-ID: <591433.c7069816402@nixpkgs.nixlore.dev>
In-Reply-To: <591433@nixpkgs.nixlore.dev>
References: <591433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591433#issuecomment-7069816402
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 591433`
Commit: [`79e09991ca3059906783a884699ebeafa1688102`](https://github.com/NixOS/nixpkgs/commit/79e09991ca3059906783a884699ebeafa1688102) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/79e09991ca3059906783a884699ebeafa1688102..pull/591433/head))
Merge: [`52ce9bf3a34250bcbfce1fb188579c3166d12fb7`](https://github.com/NixOS/nixpkgs/commit/52ce9bf3a34250bcbfce1fb188579c3166d12fb7)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44953020578/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rzmkqpp5mvfykns1pniybfwc3rd41sr5-html2pdf-0.10.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y2rzfvqgga3lw77wv7kld08pl541m06p-html2pdf-0.10.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zmvvd7n7yh4sqdislhilvqml5f58sbd4-html2pdf-0.10.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- html2pdf

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- html2pdf

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- html2pdf
