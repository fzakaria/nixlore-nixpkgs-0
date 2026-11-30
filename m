From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quill-log: 13.1.0 -> 14.0.0
Date: Mon, 30 Nov 2026 04:42:05 +0000
Message-ID: <595334.c7269006960@nixpkgs.nixlore.dev>
In-Reply-To: <595334@nixpkgs.nixlore.dev>
References: <595334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595334#issuecomment-7269006960
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595334`
Commit: [`5609513295b06b335cbf99f087c28c38b4674c1f`](https://github.com/NixOS/nixpkgs/commit/5609513295b06b335cbf99f087c28c38b4674c1f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5609513295b06b335cbf99f087c28c38b4674c1f..pull/595334/head))
Merge: [`11613ff202670f0156b26cf3b005f22b80d765ae`](https://github.com/NixOS/nixpkgs/commit/11613ff202670f0156b26cf3b005f22b80d765ae)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46353446292/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9fgcmq2a715khcxiripan8b53fqbgql1-quill-log-14.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lfr4jkyqki5mjl5kr66bnzgkb8v2j392-quill-log-14.0.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zi62l5rwdmq257v3vza77x1wxwwhg7rw-quill-log-14.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- quill-log

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- quill-log

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- quill-log
