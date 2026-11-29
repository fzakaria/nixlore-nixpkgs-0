From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] httrack: 3.51.0 -> 3.52.0
Date: Sun, 29 Nov 2026 23:58:17 +0000
Message-ID: <595224.c7264864072@nixpkgs.nixlore.dev>
In-Reply-To: <595224@nixpkgs.nixlore.dev>
References: <595224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595224#issuecomment-7264864072
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595224`
Commit: [`de0855c2bf271f01bcc79d9b2ade387f6706ccb5`](https://github.com/NixOS/nixpkgs/commit/de0855c2bf271f01bcc79d9b2ade387f6706ccb5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/de0855c2bf271f01bcc79d9b2ade387f6706ccb5..pull/595224/head))
Merge: [`e6ed879ced9db5f0f53e8a1a922ff83ade2bad69`](https://github.com/NixOS/nixpkgs/commit/e6ed879ced9db5f0f53e8a1a922ff83ade2bad69)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46325058664/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1bylbxx916z6p6lsbaapz12hdxidy996-httraqt-1.4.11 \
  /nix/store/2lkqrk2vdiwwm1jzxpchhvzhjffvilbl-httrack-3.52.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r1cn59aqi1i77gq588z48xr3swmrx6c0-httraqt-1.4.11 \
  /nix/store/ssi8ky8zjns3hiis2wpk8j5ldy53ffc7-httrack-3.52.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bxfslpwyd0ym3y2k199bsrwg6s2xcqzs-httrack-3.52.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- httrack
- httraqt

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- httrack
- httraqt

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- httrack
