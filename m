From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-credential-gcr: 2.2.1 -> 2.2.2
Date: Tue, 24 Nov 2026 07:13:09 +0000
Message-ID: <592001.c7124748405@nixpkgs.nixlore.dev>
In-Reply-To: <592001@nixpkgs.nixlore.dev>
References: <592001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592001#issuecomment-7124748405
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592001`
Commit: [`0ecf6aa4e4e2e60259a5411ba6c25374f7bf791b`](https://github.com/NixOS/nixpkgs/commit/0ecf6aa4e4e2e60259a5411ba6c25374f7bf791b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0ecf6aa4e4e2e60259a5411ba6c25374f7bf791b..pull/592001/head))
Merge: [`74d1b87fe073533b30b4dd382312764de7e8ca5a`](https://github.com/NixOS/nixpkgs/commit/74d1b87fe073533b30b4dd382312764de7e8ca5a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45345175881/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6h0bingcq6izmr0qycslvffv4jpz94k2-docker-credential-gcr-2.2.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cz5vfpbh6zzksri7qz7zwnv0cm45ncbx-docker-credential-gcr-2.2.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/954q79ap8i6slbc9mc9lc5jk3nij4gbc-docker-credential-gcr-2.2.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- docker-credential-gcr

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- docker-credential-gcr

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- docker-credential-gcr
