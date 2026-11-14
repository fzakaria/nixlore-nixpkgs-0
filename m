From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cloudflare: 5.9.0 -> 5.10.0
Date: Sat, 14 Nov 2026 09:18:23 +0000
Message-ID: <587611.c6875096182@nixpkgs.nixlore.dev>
In-Reply-To: <587611@nixpkgs.nixlore.dev>
References: <587611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587611#issuecomment-6875096182
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587611`
Commit: [`64b08a7acd7a99d971524eeb9e011cb4e759e596`](https://github.com/NixOS/nixpkgs/commit/64b08a7acd7a99d971524eeb9e011cb4e759e596) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/64b08a7acd7a99d971524eeb9e011cb4e759e596..pull/587611/head))
Merge: [`10e6f3d6c2aa26c5d99c70a2333f3025a53f65b2`](https://github.com/NixOS/nixpkgs/commit/10e6f3d6c2aa26c5d99c70a2333f3025a53f65b2)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43578481842/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/90ygkcwb8s3bw5v6z9cdydqcc50innv7-python3.14-certbot-dns-cloudflare-5.9.0-dist \
  /nix/store/2zia85c3sdmrhzcg7bid78kkb9i7j4ws-python3.13-certbot-dns-cloudflare-5.9.0-dist \
  /nix/store/i0qplfapjz5lbqrl4rpd3swx6h85vaxl-certbot-with-plugins-5.9.0 \
  /nix/store/amsad5kmb68a9zbslf5vfwahx65r492s-python3.13-cloudflare-5.10.0-dist \
  /nix/store/bljnhmks4kzxqzhr2d8nfw59xs4595bl-python3.14-cloudflare-5.10.0-dist \
  /nix/store/gjvmriz2ycir7p20ylc921mp0z8zbb03-python3.14-cloudflare-5.10.0 \
  /nix/store/jnap2zxgdvbd2wswz1pr9r7qn3f00z2a-prowler-5.49.0 \
  /nix/store/pmaigqrq2md5ad3wjc75lwcs5j5n1jd0-python3.14-certbot-dns-cloudflare-5.9.0 \
  /nix/store/rqj4gjnwxpmyf2q4dg7nz6vmixl8q4q2-python3.13-cloudflare-5.10.0 \
  /nix/store/vfiihyibzp7qr53p1bj649dg5qrmqldf-prowler-5.49.0-dist \
  /nix/store/6651q84g3fz6rq8z5nq12jpyyvn7ksy3-python3.13-certbot-dns-cloudflare-5.9.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/an9bmwsvid4jyzl78psmwwvx8ap6my4w-python3.14-cloudflare-5.10.0-dist \
  /nix/store/0q9w9xi49r617hl8d40w8xswqba8nyc1-certbot-with-plugins-5.9.0 \
  /nix/store/md7csdidwbxdfbky0cm756yqc0zjpf4b-python3.13-cloudflare-5.10.0 \
  /nix/store/z11wp44cs5ipnnmy5c4zh55wfgvc31xf-prowler-5.49.0-dist \
  /nix/store/1qcj6k889r2crlyk1lksk0q4wi2mnnjf-python3.13-certbot-dns-cloudflare-5.9.0-dist \
  /nix/store/rris5krf5015nz5h13az2m16gzcxfqdb-python3.13-certbot-dns-cloudflare-5.9.0 \
  /nix/store/dgrl5jgm812l4gz5q60fhljxzsgxvb7g-python3.14-cloudflare-5.10.0 \
  /nix/store/n0sqbx99x085ly7j7w6kkxnhmnqjihvk-python3.14-certbot-dns-cloudflare-5.9.0 \
  /nix/store/gywrqvx8w1j3fvb7bjnxfva9s93b99b9-prowler-5.49.0 \
  /nix/store/w1yynf8am6yjdav3zqwai2ljyly0lwpx-python3.14-certbot-dns-cloudflare-5.9.0-dist \
  /nix/store/iwi0fflga9zpzq04w0vhajp0dp34mzrn-python3.13-cloudflare-5.10.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zvm2xh5w0a66xrzgj3b1mncfcxasdyh6-python3.13-cloudflare-5.10.0 \
  /nix/store/ra2mjyqrxqzcwc0f7c36xcnmxw9fh7cr-python3.14-certbot-dns-cloudflare-5.9.0-dist \
  /nix/store/1sxgn4c6qnxzjn9mqhagrcvkb232zjiz-certbot-with-plugins-5.9.0 \
  /nix/store/3haggypv2r9c30nkmccfqyjfbxz0ys3h-python3.14-certbot-dns-cloudflare-5.9.0 \
  /nix/store/p0y90cmvcmsw2wikbc3wsk3y2qv3wkv0-prowler-5.49.0-dist \
  /nix/store/jvv16bkgbk53d574d91hrkbxkqwafpv3-prowler-5.49.0 \
  /nix/store/n5zw36z8gx6pb1q2244dgawwngp4x4d3-python3.13-certbot-dns-cloudflare-5.9.0-dist \
  /nix/store/7yawdr6bfj0g0pfv7jjxfn6lhbp3mv97-python3.13-cloudflare-5.10.0-dist \
  /nix/store/hjyw7qzy8i11daxrsqvc3wkhz543940q-python3.14-cloudflare-5.10.0 \
  /nix/store/amsw5i1vicy14fs90691wv3xwfb220by-python3.14-cloudflare-5.10.0-dist \
  /nix/store/5y18x4c6q95j8rmxmqp9myzhaibqg097-python3.13-certbot-dns-cloudflare-5.9.0
```
---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- python313Packages.certbot-dns-cloudflare
- python313Packages.cloudflare
- python314Packages.certbot-dns-cloudflare
- python314Packages.cloudflare
- certbot-full
- prowler

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- python313Packages.certbot-dns-cloudflare
- python313Packages.cloudflare
- python314Packages.certbot-dns-cloudflare
- python314Packages.cloudflare
- certbot-full
- prowler

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 6 packages built:

- certbot-full
- prowler
- python313Packages.certbot-dns-cloudflare
- python313Packages.cloudflare
- python314Packages.certbot-dns-cloudflare
- python314Packages.cloudflare
