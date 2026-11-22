From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn-berry: 4.18.1 -> 4.19.0
Date: Sun, 22 Nov 2026 08:43:24 +0000
Message-ID: <591581.c7076695237@nixpkgs.nixlore.dev>
In-Reply-To: <591581@nixpkgs.nixlore.dev>
References: <591581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591581#issuecomment-7076695237
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 591581 -p yarn-berry_4 -p yarn-berry_4.tests`
Commit: [`fb148374df1a8a76799b7b26f63602c6dcad6567`](https://github.com/NixOS/nixpkgs/commit/fb148374df1a8a76799b7b26f63602c6dcad6567) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fb148374df1a8a76799b7b26f63602c6dcad6567..pull/591581/head))
Merge: [`39801ba9528f68ed461b1d8b89099c7f7b6d5b92`](https://github.com/NixOS/nixpkgs/commit/39801ba9528f68ed461b1d8b89099c7f7b6d5b92)

Logs: https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/45003394665/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/26ds0k8jiyv4wlz95af83w806g9ywxsk-yarn-berry-4.19.0 \
  /nix/store/s4wf4x69a2ngd459nwzqjvig7lgz7xrh-prettier-3.9.10 \
  /nix/store/g2qv1ls5187q8jx6nybp5j8rs22xpxy3-yarn-berry-4.19.0-test-version \
  /nix/store/c5accaz2nlkmy95w240cz8l63wkvlvcg-corepack-0.36.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/856al3cskl1grnb779pxn0zidiws9gpv-yarn-berry-4.19.0 \
  /nix/store/aywinmh6mf0c3z60hf3q78m7a63mj8rm-corepack-0.36.0 \
  /nix/store/j425bkxgchc8ypgdh2mgqvgrdcaf74pk-prettier-3.9.10 \
  /nix/store/bbj6q3m6r5syp6d4s8mfjzzfhdgyjsll-yarn-berry-4.19.0-test-version
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/m8zbdcyrm29znds0qap0pxpnjsvz3qnx-corepack-0.36.0 \
  /nix/store/176a7zfkpvc7fl4sar7j8pkbsk5wc1mh-prettier-3.9.10 \
  /nix/store/jjx8lfrnp21ww2jfnjzc78zzdwb1f7iv-yarn-berry-4.19.0-test-version \
  /nix/store/d04i7dxqpc3aw9q6mz9gpjl4v6ymnayf-yarn-berry-4.19.0
```
---
### `x86_64-linux`

  :white_check_mark: 3 tests built:

- yarn-berry_4.tests.version
- yarn-berry_4.tests.corepack
- yarn-berry_4.tests.prettier

  :white_check_mark: 1 package built:

- yarn-berry_4

---
### `aarch64-linux`

  :white_check_mark: 3 tests built:

- yarn-berry_4.tests.version
- yarn-berry_4.tests.corepack
- yarn-berry_4.tests.prettier

  :white_check_mark: 1 package built:

- yarn-berry_4

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 tests built:

- yarn-berry_4.tests.corepack
- yarn-berry_4.tests.prettier
- yarn-berry_4.tests.version

  :white_check_mark: 1 package built:

- yarn-berry_4
