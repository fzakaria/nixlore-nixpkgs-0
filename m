From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jwt-cpp: 0.7.2 -> 0.7.3
Date: Tue, 24 Nov 2026 21:54:41 +0000
Message-ID: <592461.c7145550896@nixpkgs.nixlore.dev>
In-Reply-To: <592461@nixpkgs.nixlore.dev>
References: <592461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592461#issuecomment-7145550896
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592461`
Commit: [`3b19add63cb8c742a991eb3dab95e2c61bf82b0d`](https://github.com/NixOS/nixpkgs/commit/3b19add63cb8c742a991eb3dab95e2c61bf82b0d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3b19add63cb8c742a991eb3dab95e2c61bf82b0d..pull/592461/head))
Merge: [`c11d98bca6f27e574ca1a5c4cc50d3620012f40b`](https://github.com/NixOS/nixpkgs/commit/c11d98bca6f27e574ca1a5c4cc50d3620012f40b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45494180808/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9j6c513bh83d56fndmmmbklqrlr59by3-jwt-cpp-0.7.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ga512nbnvphigcw3v8bpfm5rwzvrj0vb-jwt-cpp-0.7.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0clk81i8fwkyhp7yprdm6qfdqjmvakwy-jwt-cpp-0.7.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- jwt-cpp

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- jwt-cpp

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- jwt-cpp
