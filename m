From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdbook-rss-feed-full: 2.0.0 -> 3.0.0
Date: Sun, 22 Nov 2026 07:56:23 +0000
Message-ID: <591332.c7076211575@nixpkgs.nixlore.dev>
In-Reply-To: <591332@nixpkgs.nixlore.dev>
References: <591332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591332#issuecomment-7076211575
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 591332`
Commit: [`b8635aa5e6778c501eed6fdfeb8937c9ca884950`](https://github.com/NixOS/nixpkgs/commit/b8635aa5e6778c501eed6fdfeb8937c9ca884950) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b8635aa5e6778c501eed6fdfeb8937c9ca884950..pull/591332/head))
Merge: [`12083d0af1fb146abe10893c10ab50a0176018d3`](https://github.com/NixOS/nixpkgs/commit/12083d0af1fb146abe10893c10ab50a0176018d3)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44955650994/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jhm3g5k545nk4pfdsm0mvkaa7075sg9a-mdbook-rss-feed-3.0.0 \
  /nix/store/rz31fc4ksnlahzkysr34kdwbikb8bi6y-mdbook-rss-feed-3.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/51s07iya95dnkswda5m4kn8wgfzz878c-mdbook-rss-feed-3.0.0 \
  /nix/store/vlrjz1k4j6qmfiz45gbkab38nv9lf4cl-mdbook-rss-feed-3.0.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2001ibygbvpx1fk9k161glb0035xfiqa-mdbook-rss-feed-3.0.0 \
  /nix/store/y9hfhb0ns1pfmhdi4vh9rs1prdng65hj-mdbook-rss-feed-3.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- mdbook-rss-feed
- mdbook-rss-feed-full

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- mdbook-rss-feed
- mdbook-rss-feed-full

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- mdbook-rss-feed
- mdbook-rss-feed-full
