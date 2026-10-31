From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fb303: 2026.07.27.00 -> 2026.08.31.00
Date: Sat, 31 Oct 2026 11:14:43 +0000
Message-ID: <496500.c6542660950@nixpkgs.nixlore.dev>
In-Reply-To: <496500@nixpkgs.nixlore.dev>
References: <496500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496500#issuecomment-6542660950
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 496500`
Commit: [`33b376ee2e531ef35f68eb20ee285694eeae5e1e`](https://github.com/NixOS/nixpkgs/commit/33b376ee2e531ef35f68eb20ee285694eeae5e1e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/33b376ee2e531ef35f68eb20ee285694eeae5e1e..pull/496500/head))
Merge: [`03b6908fb5fa3f9ab12fa35680d6d4c20d58a4dc`](https://github.com/NixOS/nixpkgs/commit/03b6908fb5fa3f9ab12fa35680d6d4c20d58a4dc)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41194015023/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4w79rz7cmb43adqd0jnzi4kl9b9wzy25-watchman-2026.07.27.00 \
  /nix/store/wcd5iscasbihjz5c0a8bhsrgq7qk0j1c-python3.13-pywatchman-3.0.0-dist \
  /nix/store/syxvxfcl1v3nl168rp1xh7qszb77mby3-rs-git-fsmonitor-0.2.0 \
  /nix/store/jq6333yb9xc3h9da0cn87niwh8q4lk57-edencommon-2026.07.27.00-dev \
  /nix/store/qdmw0px7mxh2nkjpw316cbpkw81r8sm3-python3.13-pywatchman-3.0.0 \
  /nix/store/jjdn6p6dckrld1l7jbw38q5r99wk2nbx-python3.14-pywatchman-3.0.0 \
  /nix/store/66lj8bipkyx9wr1kkalxvia6zj7bji7l-edencommon-2026.07.27.00 \
  /nix/store/mmrdip2xd9jqwwj60pgnd1fnqxls6k3j-python3.14-pywatchman-3.0.0-dist \
  /nix/store/diw1sz1r0712hi6224hz9kpqfkxbx924-fb303-2026.08.31.00 \
  /nix/store/09d4hghrvb80pfivym5nw9rhj581w98a-fb303-2026.08.31.00-dev
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lzamcxhai7bsc0pl1khg2g68sx6lc6af-python3.13-pywatchman-3.0.0 \
  /nix/store/bmfv957lyf6a0inwvw1x8j71cw52w9il-rs-git-fsmonitor-0.2.0 \
  /nix/store/crbkv9jgvm05lwny4yn4mhwqfdkrcasd-python3.13-pywatchman-3.0.0-dist \
  /nix/store/p9gb6a6i2qb52fhfzx740zdbchsxnlsr-edencommon-2026.07.27.00 \
  /nix/store/wfk2p3kprlsg5h2nygg8swg86qwglwg1-python3.14-pywatchman-3.0.0-dist \
  /nix/store/h4xhq1hk60sdcbn8107gmlpkm698xc5v-python3.14-pywatchman-3.0.0 \
  /nix/store/ddisms6mqmmbxw9b4yc5dx2jwvfv8brd-edencommon-2026.07.27.00-dev \
  /nix/store/irmr35x9g6kikc9djk9yscmclxs7alsl-fb303-2026.08.31.00 \
  /nix/store/8idyklh8ncsr1qir7kkybjsrx9xrankc-fb303-2026.08.31.00-dev \
  /nix/store/8gjg0mngyxlapz2zcvxgx6sifjqdcghq-watchman-2026.07.27.00
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i5a6p9x9w9m8c76n3nn25ymwd2i1ah99-fb303-2026.08.31.00 \
  /nix/store/q1gcggilapk1zhfq4vn965ffi7w77662-fb303-2026.08.31.00-dev
```
---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- fb303
- edencommon
- rs-git-fsmonitor
- watchman
- python314Packages.pywatchman
- python313Packages.pywatchman

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- edencommon
- fb303
- rs-git-fsmonitor
- watchman
- python314Packages.pywatchman
- python313Packages.pywatchman

---
### `aarch64-darwin` (sandbox = true)

  :x: 5 packages failed to build:

- edencommon
- python313Packages.pywatchman
- python314Packages.pywatchman
- rs-git-fsmonitor
- watchman

  :white_check_mark: 1 package built:

- fb303
