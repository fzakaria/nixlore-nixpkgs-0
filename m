From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mactracker: 8.2.1 -> 8.3.1
Date: Wed, 21 Oct 2026 03:08:55 +0000
Message-ID: <571203.c6307045930@nixpkgs.nixlore.dev>
In-Reply-To: <571203@nixpkgs.nixlore.dev>
References: <571203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571203#issuecomment-6307045930
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 571203`
Commit: [`38bfb1d54d993297368532be25b3bd5256522a3e`](https://github.com/NixOS/nixpkgs/commit/38bfb1d54d993297368532be25b3bd5256522a3e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/38bfb1d54d993297368532be25b3bd5256522a3e..pull/571203/head))
Merge: [`e6907cc98bd0c88648c5f2180c30f3ed959dfc29`](https://github.com/NixOS/nixpkgs/commit/e6907cc98bd0c88648c5f2180c30f3ed959dfc29)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39536650571/attempts/1

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wcrl4rjvjk8g2kl3vfwk6cf90ajkjp39-mactracker-8.3.1
```
---
### `x86_64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- mactracker
