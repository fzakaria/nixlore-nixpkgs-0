From: "vasilvestre" <vasilvestre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] frankenphp: 1.12.6 -> 1.12.7
Date: Fri, 07 Aug 2026 11:13:26 +0000
Message-ID: <550145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550145
X-GitHub-Login: vasilvestre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update frankenphp to 1.12.7, based on information from https://github.com/php/frankenphp/releases.

meta.description for frankenphp is: Modern PHP app server

meta.homepage for frankenphp is: https://github.com/php/frankenphp

meta.changelog for frankenphp is: https://github.com/php/frankenphp/releases/tag/v1.12.7

###### Updates performed
- Version update: 1.12.6 -> 1.12.7 (manual, bot was not aware of the release yet)

###### To inspect upstream changes

https://github.com/php/frankenphp/compare/v1.12.6...v1.12.7

###### Impact

**Checks done**

---

- built on NixOS
- The tests defined in `passthru.tests`, if any, passed
- found 1.12.7 with grep in /nix/store/zhqf4v1mcp885d153d6b3yn90vnayxkk-frankenphp-1.12.7
- found 1.12.7 in filename of file in /nix/store/zhqf4v1mcp885d153d6b3yn90vnayxkk-frankenphp-1.12.7

---

**Rebuild report** (if merged into master) (click to expand)
```
2 package rebuild(s)

frankenphp
tests.config-nix-unit
```
**Instructions to test this update** (click to expand)
---

Or, **build yourself**:
```
nix build github:vasilvestre/nixpkgs/441e94001#frankenphp
```
After you've downloaded or built it, look at the files and if there are any, run the binaries:
```
frankenphp version
```
which should output `FrankenPHP 1.12.7`.

---

### Pre-merge build results

We have automatically built all packages that will get rebuilt due to
this change.

This gives evidence on whether the upgrade will break dependent packages.
Note sometimes packages show up as _failed to build_ independent of the
change, simply because they are already broken on the target branch.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 550145`
Commit: `441e94001`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- frankenphp
- tests.config-nix-unit

---

###### Maintainer pings

cc @piotrkwiecinski for [testing](https://github.com/nix-community/nixpkgs-update/blob/main/doc/nixpkgs-maintainer-faq.md#r-ryantm-opened-a-pr-for-my-package-what-do-i-do).

> [!TIP]
> As a maintainer, if your package is located under `pkgs/by-name/*`, you can comment **`@NixOS/nixpkgs-merge-bot merge`** to automatically merge this update using the [`nixpkgs-merge-bot`](https://github.com/NixOS/nixpkgs/blob/master/ci/README.md#nixpkgs-merge-bot).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/550145
base-commit: 47bf34cb6fdc32ab8adbe8ed243c812431e55014
