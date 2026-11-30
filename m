From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.edge-tts: 7.3.1 -> 7.4.1
Date: Mon, 30 Nov 2026 06:42:31 +0000
Message-ID: <595394.c7270926118@nixpkgs.nixlore.dev>
In-Reply-To: <595394@nixpkgs.nixlore.dev>
References: <595394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595394#issuecomment-7270926118
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595394`
Commit: [`7d7f7ab15717fc718629867f43f73535da56c928`](https://github.com/NixOS/nixpkgs/commit/7d7f7ab15717fc718629867f43f73535da56c928) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7d7f7ab15717fc718629867f43f73535da56c928..pull/595394/head))
Merge: [`f17020bafbedf6e483315a2b7c406afe5e09992a`](https://github.com/NixOS/nixpkgs/commit/f17020bafbedf6e483315a2b7c406afe5e09992a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46365200053/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/msnysl8y15bmrmvzm2492x4l7gbzivhn-python3.13-edge-tts-7.4.1-dist \
  /nix/store/rm27m7h8falyajys4594zzfgr5h4hjib-python3.14-edge-tts-7.4.1-dist \
  /nix/store/nl29dkpywc2b9301qpjf8hrlyjnj5l90-lue-0.5.0-dist \
  /nix/store/j8cjvj7yxd27c885mq8w83s1r85bhrgg-python3.13-edge-tts-7.4.1 \
  /nix/store/syrd7vnkrwf0p8bn4l0v2daps4azpfx8-lue-0.5.0 \
  /nix/store/465imw8x9y8g457h398l7zkxw4ca4zq0-python3.14-edge-tts-7.4.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4q2f8nfvq5pg2p3b6ga468gns9kqhf9z-lue-0.5.0 \
  /nix/store/qlixl843a6wzd8imi0pzi9igi3pqr0i9-python3.13-edge-tts-7.4.1-dist \
  /nix/store/8zvhvlvcr5g2m47pka1r053v963lzrcp-lue-0.5.0-dist \
  /nix/store/q44764wkhl69090msa1axpn53329vgxc-python3.14-edge-tts-7.4.1 \
  /nix/store/57msq4b31k44zz773lrrz9f0dib1253j-python3.13-edge-tts-7.4.1 \
  /nix/store/cif4g0mpxh6mpj3dxzvidmf2hj71y25b-python3.14-edge-tts-7.4.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/85n1wslv4syi7hpqsl3j79hzn5vqq56z-python3.14-edge-tts-7.4.1-dist \
  /nix/store/sj4y68s3shpzwp1vax71syn5c9jr5hg3-python3.13-edge-tts-7.4.1-dist \
  /nix/store/852c5vfkxx1nqy5x7isdyx5dq89hdnfk-python3.13-edge-tts-7.4.1 \
  /nix/store/mf4j0fghd0i6w55623h6l3475jn1nspk-lue-0.5.0 \
  /nix/store/dga58k4rhvvryf922kgskzifbwzf1smz-lue-0.5.0-dist \
  /nix/store/7rv39nskl1bq3xsz705jxaw5nrpkgv9r-python3.14-edge-tts-7.4.1
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.edge-tts
- python314Packages.edge-tts
- lue

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.edge-tts
- python313Packages.edge-tts
- lue

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- lue
- python313Packages.edge-tts
- python314Packages.edge-tts
