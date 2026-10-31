From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-swap: 262 -> 268
Date: Sat, 31 Oct 2026 20:29:46 +0000
Message-ID: <575798.c6548746866@nixpkgs.nixlore.dev>
In-Reply-To: <575798@nixpkgs.nixlore.dev>
References: <575798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575798#issuecomment-6548746866
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 575798`
Commit: [`920f8188a80a4f4f5c1bda1ba15ea6fbaa70987a`](https://github.com/NixOS/nixpkgs/commit/920f8188a80a4f4f5c1bda1ba15ea6fbaa70987a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/920f8188a80a4f4f5c1bda1ba15ea6fbaa70987a..pull/575798/head))
Merge: [`3d4a10fe76414c192a2a85702e4fd300cb353da1`](https://github.com/NixOS/nixpkgs/commit/3d4a10fe76414c192a2a85702e4fd300cb353da1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41237934468/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d482a4pipkg1bds42h0mf04l596x17vm-llama-swap-268-kubeswap \
  /nix/store/zhfyj24zyg9hl5gl0xp7y8mch37fq6a4-llama-swap-268 \
  /nix/store/fsd7wbijas9b2nz9yxdm3li6x8dvx0kb-llama-swap-268-wol \
  /nix/store/5hk46n67bl28f54a4nhqjlxld1v2b5jz-llama-swap-268-wol \
  /nix/store/d4p7h1v8bs4nzjmw2sa3nshf6f29j4zj-llama-swap-268 \
  /nix/store/x6x2501jm7i72kr029y9l8zhnch6kjcs-llama-swap-268-utils \
  /nix/store/xar8hch6kln7hjszq8y4mx6wyzvf4yl6-llama-swap-268-vllm_wrapper \
  /nix/store/wa1z95iczqgdib7synjmn55vjqpgp3b5-llama-swap-268-utils \
  /nix/store/6yan3m57vv7zj314l2c9544918lm73f8-llama-swap-268-kubeswap \
  /nix/store/f3q069fvw7d04ln0fjjazsblp2vavd8g-llama-swap-268-vllm_wrapper
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y0iniwmr9cyvxlpl0n9alik2ihj333r5-llama-swap-268-utils \
  /nix/store/3g3bcasb8gv1nzlfs0xbdy83766s09g8-llama-swap-268-utils \
  /nix/store/3fyfy4b0z0csnlcivpzf920h7s3767wc-llama-swap-268-kubeswap \
  /nix/store/7cza77aks6qgpzably4nl7d9g9hkljsm-llama-swap-268-vllm_wrapper \
  /nix/store/szizg68npdgk3c4swph0ambpby4qr56y-llama-swap-268-wol \
  /nix/store/09qfh1jkcn260hlr5hg65vhj3xj4mv5n-llama-swap-268-kubeswap \
  /nix/store/my2ipbcbf7p0qr3xxy8qj26qr2ak3jcr-llama-swap-268 \
  /nix/store/ak1sag1vrajaycj6znkr29my9fnjybcs-llama-swap-268-vllm_wrapper \
  /nix/store/vp6a6q2d3ziv5xqg1q1c22a2b9nj50kh-llama-swap-268 \
  /nix/store/3b4hmmj39kgsgcw2vdbphwixpjz7dgc8-llama-swap-268-wol
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ayaphfalfm545y9fak35xljis874qp7l-llama-swap-268-utils \
  /nix/store/ap75i1in1nndxps8fbxhp73mswpqwf9a-llama-swap-268-kubeswap \
  /nix/store/k2dgbaihj1mg2x3lfxjijyzzbaa65q21-llama-swap-268 \
  /nix/store/1inpsfrclsifikfy3w5rvsn87cpbaxwj-llama-swap-268-wol \
  /nix/store/gzqdm6pjwzsvyq9qh0d6zsr0pk1d1y4i-llama-swap-268-vllm_wrapper \
  /nix/store/bga54fgw3qh4pnyjilg47c699fcrqpyl-llama-swap-268 \
  /nix/store/bf1nw0fknwks70492awnqxmiibpljihw-llama-swap-268-wol \
  /nix/store/31j02mvgy25qbpq9xwjkfrscg7bl6ypj-llama-swap-268-utils \
  /nix/store/p3inyd4nz156ix8bxdsw13ca42da1hwb-llama-swap-268-vllm_wrapper \
  /nix/store/s9nafshfd7h94jvffhdy0f35b2f6a694-llama-swap-268-kubeswap
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- llama-swap-minimal
- llama-swap

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- llama-swap-minimal
- llama-swap

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- llama-swap
- llama-swap-minimal
