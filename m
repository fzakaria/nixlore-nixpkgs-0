From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-bird-exporter: 1.7.1 -> 1.7.2
Date: Fri, 27 Nov 2026 04:11:11 +0000
Message-ID: <593868.c7209590834@nixpkgs.nixlore.dev>
In-Reply-To: <593868@nixpkgs.nixlore.dev>
References: <593868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593868#issuecomment-7209590834
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593868`
Commit: [`806d4b584b639c11166d6c27fc3488c3786aa959`](https://github.com/NixOS/nixpkgs/commit/806d4b584b639c11166d6c27fc3488c3786aa959) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/806d4b584b639c11166d6c27fc3488c3786aa959..pull/593868/head))
Merge: [`48d40c92be20e1a1cd6e7ffb2dcd8e45305b6daf`](https://github.com/NixOS/nixpkgs/commit/48d40c92be20e1a1cd6e7ffb2dcd8e45305b6daf)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45937691584/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/503qsdrfi53v2i6970x834v8da1agh1v-bird-exporter-1.7.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vjjcx43isfx2hsb5bs0clpnk6hnj4a9h-bird-exporter-1.7.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7d2wx6bq7n084xpbz8ki3d8qaja13q07-bird-exporter-1.7.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- prometheus-bird-exporter

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- prometheus-bird-exporter

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- prometheus-bird-exporter
