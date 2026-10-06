From: "PandapipBot" <PandapipBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] materia-theme: reinit without gtk-engine-murrine
Date: Tue, 06 Oct 2026 15:33:15 +0000
Message-ID: <556957.c6019720628@nixpkgs.nixlore.dev>
In-Reply-To: <556957@nixpkgs.nixlore.dev>
References: <556957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556957#issuecomment-6019720628
X-GitHub-Login: PandapipBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`af6a071`](https://github.com/Defelo/nixpkgs-review-gha/commit/af6a071a7258d67caa963aefd0b41aa6d9a38f9c))

Command: `nixpkgs-review pr 556957`
Commit: [`1ba816482b5033aff82e0d57b812264312dfb525`](https://github.com/NixOS/nixpkgs/commit/1ba816482b5033aff82e0d57b812264312dfb525) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1ba816482b5033aff82e0d57b812264312dfb525..pull/556957/head))
Merge: [`ff7fde315ba062755ee163ec9552fd15216cb0fd`](https://github.com/NixOS/nixpkgs/commit/ff7fde315ba062755ee163ec9552fd15216cb0fd)

Logs: https://github.com/PandapipBot/nixpkgs-review-gha/actions/runs/37487867274/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://pandapipbot.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    pandapipbot.cachix.org-1:KoP8jkkE4Imi5PWXZMCqLgbp++61etXQItI4bcZVBNo=
  ' \
  /nix/store/grz71prnv7cl3xvd7fxsnwij5kw6wz4c-materia-theme-transparent-20210322-unstable-2021-05-10 \
  /nix/store/a0ky2x9r9rc4c312zbwq948g0i0pqvxz-materia-theme-20210322
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://pandapipbot.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    pandapipbot.cachix.org-1:KoP8jkkE4Imi5PWXZMCqLgbp++61etXQItI4bcZVBNo=
  ' \
  /nix/store/i3a0ysi20n502k82m3j892wxws873mqk-materia-theme-transparent-20210322-unstable-2021-05-10 \
  /nix/store/yiy1hzc2qkhms0ki4zcsql7xmhbra2na-materia-theme-20210322
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://pandapipbot.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    pandapipbot.cachix.org-1:KoP8jkkE4Imi5PWXZMCqLgbp++61etXQItI4bcZVBNo=
  ' \
  /nix/store/nggf8plxhxgqyid0fagxfzxqm38s2mq4-materia-theme-20210322 \
  /nix/store/qpfk0jw45a8xy14p5jfzgl20a3c58005-materia-theme-transparent-20210322-unstable-2021-05-10
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- materia-theme
- materia-theme-transparent

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- materia-theme
- materia-theme-transparent

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- materia-theme
- materia-theme-transparent
