From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cdk8s-cli: 2.207.75 -> 2.207.81
Date: Fri, 13 Nov 2026 08:02:12 +0000
Message-ID: <587378.c6847501048@nixpkgs.nixlore.dev>
In-Reply-To: <587378@nixpkgs.nixlore.dev>
References: <587378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587378#issuecomment-6847501048
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587378`
Commit: [`372fd6c8e5703dfff976f4b460fa173ecd4f73ef`](https://github.com/NixOS/nixpkgs/commit/372fd6c8e5703dfff976f4b460fa173ecd4f73ef) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/372fd6c8e5703dfff976f4b460fa173ecd4f73ef..pull/587378/head))
Merge: [`e83ab95993dbca032c500eb688ec84b64f247b33`](https://github.com/NixOS/nixpkgs/commit/e83ab95993dbca032c500eb688ec84b64f247b33)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43388487624/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/h641s7w5960kmg30wz9iabbapvwc7z5y-cdk8s-cli-2.207.81
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/98rc7mr16kp34ak5lbispx17r94ajhzc-cdk8s-cli-2.207.81
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/35v0kqszv3njrb6vk0082q69g1m8qkxk-cdk8s-cli-2.207.81
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cdk8s-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cdk8s-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- cdk8s-cli
