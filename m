From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valhalla: 3.9.1 -> 3.9.3
Date: Mon, 30 Nov 2026 00:58:45 +0000
Message-ID: <594989.c7265738560@nixpkgs.nixlore.dev>
In-Reply-To: <594989@nixpkgs.nixlore.dev>
References: <594989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594989#issuecomment-7265738560
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594989`
Commit: [`3f198890187588dc98e54e95572900db4298b445`](https://github.com/NixOS/nixpkgs/commit/3f198890187588dc98e54e95572900db4298b445) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3f198890187588dc98e54e95572900db4298b445..pull/594989/head))
Merge: [`311874c6c191192e65c8c542015874c5a6f14fc1`](https://github.com/NixOS/nixpkgs/commit/311874c6c191192e65c8c542015874c5a6f14fc1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46330458248/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mhfjd17344b3zq6y0f1hgp7kcrqvhrrx-osmscout-server-3.1.5 \
  /nix/store/ga0wdjcxkds1nnq0qpmsyz5yh3if61p5-valhalla-3.9.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k2y6cz6xivqj9dgy87yb6ilx1wgsz7v4-valhalla-3.9.3 \
  /nix/store/0yg30hn8lraav87sclc78yhl86q20nmk-osmscout-server-3.1.5
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qxf3gzp00s2l9mbd2d46svci5jfz3c55-valhalla-3.9.3
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- valhalla
- osmscout-server

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- valhalla
- osmscout-server

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- valhalla
