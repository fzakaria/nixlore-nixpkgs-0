From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sstorytime: 1.0-beta-unstable-2026-09-15 -> 1.0.0-unstable-2026-10-28
Date: Sat, 31 Oct 2026 05:28:59 +0000
Message-ID: <567256.c6539569511@nixpkgs.nixlore.dev>
In-Reply-To: <567256@nixpkgs.nixlore.dev>
References: <567256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567256#issuecomment-6539569511
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 567256`
Commit: [`0c7012454ab2c985f016242a66af6fd3963a3028`](https://github.com/NixOS/nixpkgs/commit/0c7012454ab2c985f016242a66af6fd3963a3028) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0c7012454ab2c985f016242a66af6fd3963a3028..pull/567256/head))
Merge: [`9a15d22dd70fb31ccbb08c715fcda04f893cd370`](https://github.com/NixOS/nixpkgs/commit/9a15d22dd70fb31ccbb08c715fcda04f893cd370)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41172579379/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ak0ag9rla38cwqr11yy1k1hfix040cc8-sstorytime-1.0.0-unstable-2026-10-28 \
  /nix/store/zgwbs5ddhnqkf8zaiqf4f27c9q5d0rqd-sstorytime-1.0.0-unstable-2026-10-28-examples
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7llylpy1y902dv1zzn8ps2v3l6lz90k1-sstorytime-1.0.0-unstable-2026-10-28-examples \
  /nix/store/a0qsd2ad6w6n1wv7b73ia5crg9f164fg-sstorytime-1.0.0-unstable-2026-10-28
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sstorytime

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sstorytime
