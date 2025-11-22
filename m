From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] python3Packages.readabilipy: regenerate lockfile
Date: Sat, 22 Nov 2025 15:24:15 +0000
Message-ID: <464008.c3566802328@nixpkgs.nixlore.dev>
In-Reply-To: <464008@nixpkgs.nixlore.dev>
References: <464008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464008#issuecomment-3566802328
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 464008`
Commit: [`3f840605889576d713f0a9d3633bc12577e83820`](https://github.com/NixOS/nixpkgs/commit/3f840605889576d713f0a9d3633bc12577e83820) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3f840605889576d713f0a9d3633bc12577e83820..pull/464008/head))
Merge: [`88414d8e156db7d2aef400c4c8e11f0969e55da5`](https://github.com/NixOS/nixpkgs/commit/88414d8e156db7d2aef400c4c8e11f0969e55da5)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/19597344208

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-464008-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/8f8ijfrn4lm2dc51hmd7zjks8y70yyqv-python3.12-iocsearcher-2.4.8 \
  /nix/store/gqv2wd8xj1xzxyap2cwg6ms81739fyq8-python3.12-iocsearcher-2.4.8-dist \
  /nix/store/xp6dn29jzryml5wvncphs3rcbs1ncsz2-python3.12-readabilipy-0.3.0 \
  /nix/store/ssnvbiryr3i16v0grbfyv2vs7l3ndfbh-python3.12-readabilipy-0.3.0-dist \
  /nix/store/lwxsq2id8g7bsxfy00f5gd8385c6azgc-python3.13-iocsearcher-2.4.8 \
  /nix/store/5xclfvh6b33frhr17a199hgq50hcffdf-python3.13-iocsearcher-2.4.8-dist \
  /nix/store/jm4yap5ww8synqk7jzghg1m5475h64a3-python3.13-readabilipy-0.3.0 \
  /nix/store/z9a1jyqlqd8mvlirhvy70xciv5pbdkwp-python3.13-readabilipy-0.3.0-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-464008-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/8hlc81xnn9n9dd3jfx5l5nw0qdcgv0a4-python3.12-iocsearcher-2.4.8 \
  /nix/store/xwg4asv8nkgadl251633kb980jrv4k0p-python3.12-iocsearcher-2.4.8-dist \
  /nix/store/9aarqa4nmxqbqn7h5ydwyb0qrvdciza0-python3.12-readabilipy-0.3.0 \
  /nix/store/z1ybz9mqj2prw9wa9ig0851h28pzhsq7-python3.12-readabilipy-0.3.0-dist \
  /nix/store/72mgy6jwd3ilqkpwds50bn9g79n1zid5-python3.13-iocsearcher-2.4.8 \
  /nix/store/96m1nikhsnlnfgk8r8n5q2xmxlpwbwn6-python3.13-iocsearcher-2.4.8-dist \
  /nix/store/6cmagcax96si261ysm768dc0760938s3-python3.13-readabilipy-0.3.0 \
  /nix/store/w8df94mv8qjn4bh8pbq7nv00hch63n9j-python3.13-readabilipy-0.3.0-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-464008-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/9vyfw0v1kkk234nlgjfrhlicin5zxv59-python3.12-iocsearcher-2.4.8 \
  /nix/store/94r9ca2qa9z6sl956lds1ngrxy46b1s3-python3.12-iocsearcher-2.4.8-dist \
  /nix/store/izmcvgyh1bz5vgcha5vdhybdrx1hpism-python3.12-readabilipy-0.3.0 \
  /nix/store/vxzzmjn58f0r6x85knmyvgl257mw4nd4-python3.12-readabilipy-0.3.0-dist \
  /nix/store/3d7dh7ijk7k7j7wwrdhg0xxyiz2rjkix-python3.13-iocsearcher-2.4.8 \
  /nix/store/vk69f1b284rjhzzmkqnhhvlvna5gnf8j-python3.13-iocsearcher-2.4.8-dist \
  /nix/store/p2iz3k841vzbbwvb5yyj5xzw6x1l52a1-python3.13-readabilipy-0.3.0 \
  /nix/store/9c869wa5qji0an8w6jd8fssvwkvn0r3y-python3.13-readabilipy-0.3.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-464008-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/qvrxzq41k1gl2fs6g30sn4phlwnddib0-python3.12-iocsearcher-2.4.8 \
  /nix/store/13ng0xxqxkffinnm29rphr6z2dp4hjbf-python3.12-iocsearcher-2.4.8-dist \
  /nix/store/i0gy22p5id7nsv6q38cmjfbzhvp119ql-python3.12-readabilipy-0.3.0 \
  /nix/store/1hqsr490l8g5qdqy0ss7s48kkb6vl3c6-python3.12-readabilipy-0.3.0-dist \
  /nix/store/j7ks09z87jhzk8lqb2ix39m7pa5fk7ps-python3.13-iocsearcher-2.4.8 \
  /nix/store/7xb5jlhvkczcz9d1kh38vw0mszwi1drj-python3.13-iocsearcher-2.4.8-dist \
  /nix/store/ssrl875a1s2inz7plnm8clhwkjjy6pja-python3.13-readabilipy-0.3.0 \
  /nix/store/4qxy0vlgfb9mp46wpchd1cfp2fy4hf77-python3.13-readabilipy-0.3.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- iocsearcher (python312Packages.iocsearcher)
- iocsearcher.dist (python312Packages.iocsearcher.dist)
- python312Packages.readabilipy
- python312Packages.readabilipy.dist
- python313Packages.iocsearcher
- python313Packages.iocsearcher.dist
- python313Packages.readabilipy
- python313Packages.readabilipy.dist

---
### `aarch64-linux`

  :white_check_mark: 8 packages built:

- iocsearcher (python312Packages.iocsearcher)
- iocsearcher.dist (python312Packages.iocsearcher.dist)
- python312Packages.readabilipy
- python312Packages.readabilipy.dist
- python313Packages.iocsearcher
- python313Packages.iocsearcher.dist
- python313Packages.readabilipy
- python313Packages.readabilipy.dist

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 8 packages built:

- iocsearcher (python312Packages.iocsearcher)
- iocsearcher.dist (python312Packages.iocsearcher.dist)
- python312Packages.readabilipy
- python312Packages.readabilipy.dist
- python313Packages.iocsearcher
- python313Packages.iocsearcher.dist
- python313Packages.readabilipy
- python313Packages.readabilipy.dist

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 8 packages built:

- iocsearcher (python312Packages.iocsearcher)
- iocsearcher.dist (python312Packages.iocsearcher.dist)
- python312Packages.readabilipy
- python312Packages.readabilipy.dist
- python313Packages.iocsearcher
- python313Packages.iocsearcher.dist
- python313Packages.readabilipy
- python313Packages.readabilipy.dist
