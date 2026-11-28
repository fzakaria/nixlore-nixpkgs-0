From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qwen-code: 0.27.4 -> 0.28.7
Date: Sat, 28 Nov 2026 09:21:45 +0000
Message-ID: <594487.c7237189239@nixpkgs.nixlore.dev>
In-Reply-To: <594487@nixpkgs.nixlore.dev>
References: <594487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594487#issuecomment-7237189239
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594487`
Commit: [`a44e312432ef65e6f22953c66538d8ba7a3e5f4e`](https://github.com/NixOS/nixpkgs/commit/a44e312432ef65e6f22953c66538d8ba7a3e5f4e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a44e312432ef65e6f22953c66538d8ba7a3e5f4e..pull/594487/head))
Merge: [`a4e6979ee05c990cd40b867b64756bc50b119bb0`](https://github.com/NixOS/nixpkgs/commit/a4e6979ee05c990cd40b867b64756bc50b119bb0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46127893488/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/05354m6hs4g5m9k07vi5f06x2xvw2gdv-qwen-code-0.28.7
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fjpm2qg5rkc8n0h62c3jl5k38z6is4qv-qwen-code-0.28.7
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fbn1n2bc1y0cpqyh3y1hyljw5f5w2fgf-qwen-code-0.28.7
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- qwen-code

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- qwen-code

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- qwen-code
