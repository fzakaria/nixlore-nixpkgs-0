From: "MCSeekeri" <MCSeekeri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geph: 0.2.102 -> 5.9.1, gephgui-wry: 5.7.2 -> 5.9.1
Date: Sat, 14 Nov 2026 16:16:29 +0000
Message-ID: <586008.c6880480920@nixpkgs.nixlore.dev>
In-Reply-To: <586008@nixpkgs.nixlore.dev>
References: <586008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586008#issuecomment-6880480920
X-GitHub-Login: MCSeekeri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`272fbe1`](https://github.com/Defelo/nixpkgs-review-gha/commit/272fbe1ae308c5076fed59d02e08627e9e6fd39f))

Command: `nixpkgs-review pr 586008`
Commit: [`e3f7d373521d84e8e5dfd85e39f9152fd95d542a`](https://github.com/NixOS/nixpkgs/commit/e3f7d373521d84e8e5dfd85e39f9152fd95d542a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e3f7d373521d84e8e5dfd85e39f9152fd95d542a..pull/586008/head))
Merge: [`bf0f0077401309dd4f7da92569ed51f93152e2b0`](https://github.com/NixOS/nixpkgs/commit/bf0f0077401309dd4f7da92569ed51f93152e2b0)

Logs: https://github.com/MCSeekeri/nixpkgs-review-gha/actions/runs/43614278518/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://naomi.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    naomi.cachix.org-1:hxey2ZitN/9pXiP9hPiZfCI+jzd4jJiaTzJQZIfaj9o=
  ' \
  /nix/store/z880l2bv12ckxilrbl4m6cvsqlbhgcab-gephgui-wry-5.9.1 \
  /nix/store/v1r6j2w6n7sx2yldh2mf5ik2a05mmiix-geph5-5.9.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://naomi.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    naomi.cachix.org-1:hxey2ZitN/9pXiP9hPiZfCI+jzd4jJiaTzJQZIfaj9o=
  ' \
  /nix/store/f578qfysrpdfla29z777kr8jxdd8nksv-geph5-5.9.1 \
  /nix/store/ggmwq7c4zvbiqi5xhs3jadzx4ksxipj2-gephgui-wry-5.9.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://naomi.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    naomi.cachix.org-1:hxey2ZitN/9pXiP9hPiZfCI+jzd4jJiaTzJQZIfaj9o=
  ' \
  /nix/store/chm62ygcgjkv1x5i81i1wlgcf9p0vwbj-geph5-5.9.1
```
---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 2 packages built:

- geph
- gephgui-wry

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 2 packages built:

- geph
- gephgui-wry

---
### `aarch64-darwin` (sandbox = relaxed)

  :fast_forward: 1 package marked as broken and skipped:

- gephgui-wry

  :white_check_mark: 1 package built:

- geph
