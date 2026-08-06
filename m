From: "vasilvestre" <vasilvestre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] phpExtensions.blackfire: 2026.7.1 -> 2026.8.1
Date: Thu, 06 Aug 2026 07:39:28 +0000
Message-ID: <549799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549799
X-GitHub-Login: vasilvestre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bump the Blackfire PHP probe to the latest release, per `https://blackfire.io/api/v1/releases` (`.probe.php = 2026.8.1`). This update was made based on information from `passthru.updateScript`.

meta.description for phpExtensions.blackfire is: Blackfire Profiler PHP module

meta.homepage for phpExtensions.blackfire is: https://blackfire.io/

###### Updates performed
- Ran `passthru.updateScript` (`nix-shell maintainers/scripts/update.nix --argstr package php84Extensions.blackfire`)
- All platform/PHP hashes refreshed by the script

###### To inspect upstream changes

https://blackfire.io/docs/up-and-running/changelog

###### Impact

**Checks done**

---

- built on NixOS (x86_64-linux)
- The tests defined in `passthru.tests`, if any, passed (none defined for this package)
- found 2026.8.1 with grep in /nix/store/3danyxixfd0ymh2ih0yhf51r1wrzaghc8-php-blackfire-2026.8.1
- found 2026.8.1 in filename of file in /nix/store/3danyxixfd0ymh2ih0yhf51r1wrzaghc8-php-blackfire-2026.8.1

---

**Instructions to test this update** (click to expand)
---

Either **build yourself**:
```
nix build github:vasilvestre/nixpkgs/10cb5a6ee#phpExtensions.blackfire
```
After you've downloaded or built it, look at the files and if there are any, run the binaries:
```
ls -la /nix/store/3r2ynxixfd0ymh2ih0yhf51r1wrzaghc8-php-blackfire-2026.8.1
```
---

### Pre-merge build results

We have automatically built the packages this change rebuilds on this machine.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Commit: `10cb5a6ee`

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- php82Extensions.blackfire
- php83Extensions.blackfire
- php84Extensions.blackfire
- php85Extensions.blackfire

---

###### Maintainer pings

cc @spk

> [!TIP]
> As a maintainer, if your package is located under `pkgs/by-name/*`, you can comment **`@NixOS/nixpkgs-merge-bot merge`** to automatically merge this update using the [`nixpkgs-merge-bot`](https://github.com/NixOS/nixpkgs/blob/master/ci/README.md#nixkgs-merge-bot).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/549799
base-commit: b73c8df00162937c86088669324a949cf7f68169
