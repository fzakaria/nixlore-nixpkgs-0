From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-cdk-cli: 2.1142.0 -> 2.1146.1
Date: Wed, 21 Oct 2026 10:34:17 +0000
Message-ID: <569687.c6313861480@nixpkgs.nixlore.dev>
In-Reply-To: <569687@nixpkgs.nixlore.dev>
References: <569687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569687#issuecomment-6313861480
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 569687`
Commit: [`6406895ead340c0257c5590109fd96697343f29d`](https://github.com/NixOS/nixpkgs/commit/6406895ead340c0257c5590109fd96697343f29d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6406895ead340c0257c5590109fd96697343f29d..pull/569687/head))
Merge: [`b25b1048c7e95a08681d0f16b48c36a2a9034baa`](https://github.com/NixOS/nixpkgs/commit/b25b1048c7e95a08681d0f16b48c36a2a9034baa)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39584496185/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z6h00z37b7s4m75ldhyy5q13w1lzfi9v-aws-cdk-cli-2.1145.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d0jbl650qzq9x0r3z72rykfzmhzad8p0-aws-cdk-cli-2.1145.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- aws-cdk-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- aws-cdk-cli

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- aws-cdk-cli
