From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] yarn-berry: 4.13.0 -> 4.14.1
Date: Wed, 29 Apr 2026 21:07:15 +0000
Message-ID: <513745.c4347518901@nixpkgs.nixlore.dev>
In-Reply-To: <513745@nixpkgs.nixlore.dev>
References: <513745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513745#issuecomment-4347518901
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 513745 -p ansible-language-server`
Commit: [`787490f0408fa31fd7ffd79bec6b8b1cc489d6d5`](https://github.com/NixOS/nixpkgs/commit/787490f0408fa31fd7ffd79bec6b8b1cc489d6d5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/787490f0408fa31fd7ffd79bec6b8b1cc489d6d5..pull/513745/head))
Merge: [`a3dbbd779dbdd453bd6433f917aae186584b7c98`](https://github.com/NixOS/nixpkgs/commit/a3dbbd779dbdd453bd6433f917aae186584b7c98)

Logs: https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/25129789483

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-513745-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/gidcijwdmy105cya45ic6fd9wgn2z8lz-ansible-language-server-1.2.4
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-513745-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/8g2z0jfndvnwspnx58faxcqkwsfazisv-ansible-language-server-1.2.4
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-513745-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/g3g4gy36gjhi4rcxs8fricwza5wx9d5y-ansible-language-server-1.2.4
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-513745-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/vn9j49827i3s9z1wfhqg6zppzsdhrwk0-ansible-language-server-1.2.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ansible-language-server

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ansible-language-server

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- ansible-language-server

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- ansible-language-server
