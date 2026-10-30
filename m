From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.typeshed-client: 2.13.0 -> 2.15.0
Date: Fri, 30 Oct 2026 15:33:10 +0000
Message-ID: <575446.c6526646996@nixpkgs.nixlore.dev>
In-Reply-To: <575446@nixpkgs.nixlore.dev>
References: <575446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575446#issuecomment-6526646996
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 575446`
Commit: [`c6a81456eede0f2ecdb8dd3d60e375db41090eac`](https://github.com/NixOS/nixpkgs/commit/c6a81456eede0f2ecdb8dd3d60e375db41090eac) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c6a81456eede0f2ecdb8dd3d60e375db41090eac..pull/575446/head))
Merge: [`2e6ef3d5386e6b08c3e2901230eab184da116017`](https://github.com/NixOS/nixpkgs/commit/2e6ef3d5386e6b08c3e2901230eab184da116017)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41071723791/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dnxhgzg8pwnxwblx4192p5jfpxqwxdqs-python3.14-typeshed-client-2.14.0 \
  /nix/store/g49qk191z978z9pqj8kbaaf56g3d3bjx-python3.14-typeshed-client-2.14.0-dist \
  /nix/store/r5ghdrc52jmzn2jnc9sv2z6f18ryivkb-piper-tts-1.8.0 \
  /nix/store/pj2pvk8qhxwvdh97shq7c7y6j6frhrnv-python3.13-typeshed-client-2.14.0-dist \
  /nix/store/klhn091lhll12mvxh8lk4jagdy05zqdc-convertx-0.20.0 \
  /nix/store/3vav2z628yblmd9127gar1hn2nylm89b-python3.13-typeshed-client-2.14.0 \
  /nix/store/rdaw8n9fpvxcmw3rm84dpnc9jmwdp3v1-wyoming-piper-2.5.2-dist \
  /nix/store/l9hfa2c8kym9558wbnf8ld0pa1fbhdsk-calibre-9.17.0 \
  /nix/store/sfdspy9nlxy3gcdpvl0ri94iwj27a9xm-wyoming-piper-2.5.2 \
  /nix/store/i30iniz0pdhc9h0bbjh4mzm2lyq8y714-unbook-0.9.1 \
  /nix/store/1jkzq0z9p6yxixdlpsnvivz0xkx3zd2g-piper-tts-1.8.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4n9scj9hpn914wcabaf5gylg6yjv2kf4-piper-tts-1.8.0-dist \
  /nix/store/yqy435y2mddrivf8n02c80d2bhv67wxl-python3.14-typeshed-client-2.14.0 \
  /nix/store/l51i6ny4vvi3cab2rinnk52x39rd77ld-python3.14-typeshed-client-2.14.0-dist \
  /nix/store/0qhvaryydxcsakxn3h07h4g5060varpv-piper-tts-1.8.0 \
  /nix/store/yzw427lmb56cn67i7ssr10vva62zlqcs-calibre-9.17.0 \
  /nix/store/rwa98vj7nncxj4hy7xy2nc5s7s9glybq-python3.13-typeshed-client-2.14.0-dist \
  /nix/store/napx3vc7jwfab5xirnw476ai57qrqq6m-python3.13-typeshed-client-2.14.0 \
  /nix/store/ajphdfbnvb3b9hn3npqqhhhgz3akrdl7-convertx-0.20.0 \
  /nix/store/fd4rgywd439y7dv26z0di79pwfnpg7kj-unbook-0.9.1 \
  /nix/store/aspmvz8wc4ybwfzs52hsj5bc0x51icl9-wyoming-piper-2.5.2 \
  /nix/store/y73b7a8klp6blz6jchr39x2074vj3g86-wyoming-piper-2.5.2-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j575f1w8k5ldb2irya9g1crlwarbbgzy-wyoming-piper-2.5.2 \
  /nix/store/98qn8vkajnhwda2c2n99930yard0vb90-wyoming-piper-2.5.2-dist \
  /nix/store/jj8fkhlc7rmzr2cqxhzv7168ssx8jjca-python3.13-typeshed-client-2.14.0-dist \
  /nix/store/i0iil7kys4yncj6hlalbkl155cb3z4zj-piper-tts-1.8.0 \
  /nix/store/q8klffc8qsf6jsfbk79z3g753kjwp7iw-python3.14-typeshed-client-2.14.0 \
  /nix/store/zh828qr6nd7p2j0cafr5xy53k5ll61ni-piper-tts-1.8.0-dist \
  /nix/store/i8wm22h3d6chcxknay4sv3qn0sirijgs-python3.13-typeshed-client-2.14.0 \
  /nix/store/sl9c3hcsvf3sjx4zx4km9l09ps6anfjf-python3.14-typeshed-client-2.14.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- piper-tts
- python313Packages.typeshed-client
- python314Packages.typeshed-client
- calibre
- unbook
- wyoming-piper
- convertx

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- piper-tts
- python313Packages.typeshed-client
- python314Packages.typeshed-client
- calibre
- unbook
- wyoming-piper
- convertx

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- piper-tts
- python313Packages.typeshed-client
- python314Packages.typeshed-client
- wyoming-piper
