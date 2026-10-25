From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fatou: 0.23.0 -> 0.24.0
Date: Sun, 25 Oct 2026 07:14:07 +0000
Message-ID: <578440.c6394763479@nixpkgs.nixlore.dev>
In-Reply-To: <578440@nixpkgs.nixlore.dev>
References: <578440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578440#issuecomment-6394763479
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 578440`
Commit: [`5e0945d2ed5e4c7c563c9214f7e7f870e1315b6f`](https://github.com/NixOS/nixpkgs/commit/5e0945d2ed5e4c7c563c9214f7e7f870e1315b6f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5e0945d2ed5e4c7c563c9214f7e7f870e1315b6f..pull/578440/head))
Merge: [`9783997467af1e6f7a07cb48519d5c1d35b7481c`](https://github.com/NixOS/nixpkgs/commit/9783997467af1e6f7a07cb48519d5c1d35b7481c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40170995371/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n8ma23q3zrqjgimyzwji7s7nhv1whm81-fatou-0.24.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/58irkd8yk5lwc99rv9xxz5dprsk8579i-fatou-0.24.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/16lj8s48f7f666bszbjzg3x98aa9r7vl-fatou-0.24.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- fatou

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- fatou

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- fatou
