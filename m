From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotifast: 0.17.1 -> 0.17.2
Date: Sun, 22 Nov 2026 21:03:39 +0000
Message-ID: <591700.c7085753951@nixpkgs.nixlore.dev>
In-Reply-To: <591700@nixpkgs.nixlore.dev>
References: <591700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591700#issuecomment-7085753951
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 591700`
Commit: [`72b8aacb876befbd4d928b426ad4042b7d1f81fa`](https://github.com/NixOS/nixpkgs/commit/72b8aacb876befbd4d928b426ad4042b7d1f81fa) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/72b8aacb876befbd4d928b426ad4042b7d1f81fa..pull/591700/head))
Merge: [`b4599872e4f5ff3ca6c78618dabdddb4ce529576`](https://github.com/NixOS/nixpkgs/commit/b4599872e4f5ff3ca6c78618dabdddb4ce529576)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45065766136/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/si9z5d0ivz96wkmckinmnilvif8ifsiw-spotifast-0.17.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c3lwidq6hn4bqizav7cvsahajw4akyx6-spotifast-0.17.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- spotifast

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- spotifast

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- spotifast
