From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepseek-harness: 0.2.1-alpha.3 -> 0.2.1-rc.3
Date: Sat, 24 Oct 2026 22:42:53 +0000
Message-ID: <578424.c6390466370@nixpkgs.nixlore.dev>
In-Reply-To: <578424@nixpkgs.nixlore.dev>
References: <578424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578424#issuecomment-6390466370
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 578424`
Commit: [`196d30985269bdc0013ea6aab970abd9941389ac`](https://github.com/NixOS/nixpkgs/commit/196d30985269bdc0013ea6aab970abd9941389ac) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/196d30985269bdc0013ea6aab970abd9941389ac..pull/578424/head))
Merge: [`5b5987a09e80ec8e54aa1d52e7522ae20687201b`](https://github.com/NixOS/nixpkgs/commit/5b5987a09e80ec8e54aa1d52e7522ae20687201b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40138805354/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0gllavpbmbsndrw0ipp1kcngzps338fl-deepseek-harness-0.2.1-rc.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p4sfal6zy11kvqq4j7mjs4k0mjsp5j1q-deepseek-harness-0.2.1-rc.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- deepseek-harness

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- deepseek-harness
