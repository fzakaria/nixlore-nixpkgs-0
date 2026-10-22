From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wabt: 1.0.41 -> 1.0.42
Date: Thu, 22 Oct 2026 16:42:40 +0000
Message-ID: <563659.c6346092427@nixpkgs.nixlore.dev>
In-Reply-To: <563659@nixpkgs.nixlore.dev>
References: <563659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563659#issuecomment-6346092427
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 563659`
Commit: [`1ad8ade9b16dbf4c12f5b1baf91bc614036c6e03`](https://github.com/NixOS/nixpkgs/commit/1ad8ade9b16dbf4c12f5b1baf91bc614036c6e03) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1ad8ade9b16dbf4c12f5b1baf91bc614036c6e03..pull/563659/head))
Merge: [`00b9b989bf51ce01bec68448685a41403b0c902e`](https://github.com/NixOS/nixpkgs/commit/00b9b989bf51ce01bec68448685a41403b0c902e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39812774663/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/489lfryg0xrdsvh8xnc69ld541h2glwm-wabt-1.0.42 \
  /nix/store/ixp5h4h60k9pksq21wj39mw0kk3rb6yr-diffoscope-333-man \
  /nix/store/hizadympnj2bgx58kmwh0bdf02w55hzf-diffoscope-333-dist \
  /nix/store/jv28zqf3jjbjq3bhym9ss3lgmn29gk83-diffoscope-333
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0nkinix2a01ia2npf668rqpy9gsv4fa5-wabt-1.0.42 \
  /nix/store/n4bk2649cav6igrxan1q29k3y880nn2z-diffoscope-333 \
  /nix/store/p9fr160w0nj66ajwn2ps6ig6dhk2j1l4-diffoscope-333-man \
  /nix/store/8vzmajxbk3qma76jawz3w615l47hklds-diffoscope-333-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nr0sjf9r5zms8zjr60cjhblncl9g7adl-wabt-1.0.42
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- wabt
- diffoscope

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- wabt
- diffoscope

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- diffoscope

  :white_check_mark: 1 package built:

- wabt
