From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flash-attn-4: 4.0.0.beta40 -> 4.0.0.beta41
Date: Sun, 29 Nov 2026 06:00:26 +0000
Message-ID: <594795.c7251588908@nixpkgs.nixlore.dev>
In-Reply-To: <594795@nixpkgs.nixlore.dev>
References: <594795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594795#issuecomment-7251588908
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594795`
Commit: [`737a4cc3b3f23cb516a4e93975cf5fd8d54255fa`](https://github.com/NixOS/nixpkgs/commit/737a4cc3b3f23cb516a4e93975cf5fd8d54255fa) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/737a4cc3b3f23cb516a4e93975cf5fd8d54255fa..pull/594795/head))
Merge: [`b4100ad876646d27f5427a8fe4aec7a2ed1a2ac5`](https://github.com/NixOS/nixpkgs/commit/b4100ad876646d27f5427a8fe4aec7a2ed1a2ac5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46230715480/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fb34vb543lal9wa2467j60lp0z64ybdf-python3.13-flash-attn-4-4.0.0.beta41 \
  /nix/store/s0wrmkgbvz71bvw6krcxh5kzwplq5j6v-python3.13-flash-attn-4-4.0.0.beta41-dist \
  /nix/store/l7zxw5mnyn9j11f36ky0hgglnfis2y6q-python3.14-flash-attn-4-4.0.0.beta41 \
  /nix/store/41mqsw99mrmwjxks093v37lkv7yc5g99-python3.14-flash-attn-4-4.0.0.beta41-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6mmnjbrfbprawgq6ggcz3w767b8scwy3-python3.13-flash-attn-4-4.0.0.beta41-dist \
  /nix/store/qkfx4gvad3lywiyd2x7vk1wxs69lryds-python3.14-flash-attn-4-4.0.0.beta41 \
  /nix/store/is159xsiparv5k0al5aqxqp6lf6cib01-python3.14-flash-attn-4-4.0.0.beta41-dist \
  /nix/store/0rfc4d8dng8kwhlzzm5ihi74lk2448pa-python3.13-flash-attn-4-4.0.0.beta41
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.flash-attn-4
- python314Packages.flash-attn-4

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.flash-attn-4
- python314Packages.flash-attn-4
