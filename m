From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rspamd: 4.2.2 -> 4.2.3
Date: Sat, 24 Oct 2026 22:52:38 +0000
Message-ID: <578389.c6390555309@nixpkgs.nixlore.dev>
In-Reply-To: <578389@nixpkgs.nixlore.dev>
References: <578389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578389#issuecomment-6390555309
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 578389`
Commit: [`43367327fc7100a7bd319a1bf4e7dffeb7626a29`](https://github.com/NixOS/nixpkgs/commit/43367327fc7100a7bd319a1bf4e7dffeb7626a29) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/43367327fc7100a7bd319a1bf4e7dffeb7626a29..pull/578389/head))
Merge: [`d6bd4b865fa6e97b78c7df0043e5edd237ac0965`](https://github.com/NixOS/nixpkgs/commit/d6bd4b865fa6e97b78c7df0043e5edd237ac0965)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40139850112/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rdhbjgc5x5vz413792900dhlrl93h8ag-rspamd-4.2.3 \
  /nix/store/pn5nd4l9qllfjxv4c3861dy52wqmhbsq-rspamd-trainer-unstable-2023-11-27 \
  /nix/store/84jcs01rfp0hvsik87y76qsalz63ybjc-rspamd-trainer-unstable-2023-11-27-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z4k89zc848h9yjgr6jgpnr0yfq0z6zi1-rspamd-trainer-unstable-2023-11-27-dist \
  /nix/store/viyg6q7crpzx8i715ph9xnv9pmc08mn3-rspamd-4.2.3 \
  /nix/store/lf2dngchqjx3pp82gs2rdrd8av7z3v3v-rspamd-trainer-unstable-2023-11-27
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- rspamd
- rspamd-trainer

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- rspamd
- rspamd-trainer
