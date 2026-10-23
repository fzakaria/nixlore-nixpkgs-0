From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tanka: 0.38.0 -> 0.39.4
Date: Fri, 23 Oct 2026 05:28:36 +0000
Message-ID: <557045.c6358127206@nixpkgs.nixlore.dev>
In-Reply-To: <557045@nixpkgs.nixlore.dev>
References: <557045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557045#issuecomment-6358127206
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 557045`
Commit: [`a13ed0522a80d13730084b5c8785acea1b06dd73`](https://github.com/NixOS/nixpkgs/commit/a13ed0522a80d13730084b5c8785acea1b06dd73) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a13ed0522a80d13730084b5c8785acea1b06dd73..pull/557045/head))
Merge: [`e5cc0c1b49c5952ccaeed215079045ab6f7d2cb0`](https://github.com/NixOS/nixpkgs/commit/e5cc0c1b49c5952ccaeed215079045ab6f7d2cb0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39905549201/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/scqlv3iaqv4pq01i034xbw2cmri3gsm6-tanka-0.39.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mljpprfzz07m2jyljxf38fmlsbjjzr4s-tanka-0.39.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/djb4a9cd1lb97c4n073yfvkhl01s0kqs-tanka-0.39.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- tanka

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- tanka

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- tanka
