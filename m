From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skia: 129-unstable-2024-09-18 -> chrome-m139-unstable-2025-09-16
Date: Tue, 30 Sep 2025 21:17:20 +0000
Message-ID: <447581.c3353836721@nixpkgs.nixlore.dev>
In-Reply-To: <447581@nixpkgs.nixlore.dev>
References: <447581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447581#issuecomment-3353836721
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 447581`
Commit: `116a2927f933cdcfb69b392b40ba2d4a6e461bde`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- ladybird

  :white_check_mark: 2 packages built:

- nixpkgs-manual
- skia

---

Error logs: `x86_64-linux`

ladybird
<pre>-- Found Python3: /nix/store/829wb290i87wngxlh404klwxql5v18p4-python3-3.13.7/bin/python3.13 (found version &quot;3.13.7&quot;) found components: Interpreter
-- Found ICU: /nix/store/083x1zrd8rnrkq1plphxvc2vdzgk8dvj-icu4c-76.1-dev/include (found suitable version &quot;76.1&quot;, minimum required is &quot;76&quot;) found components: data i18n uc
-- Skipping download of https://raw.githubusercontent.com/publicsuffix/list/master/public_suffix_list.dat, expecting it to be in /build/source/build/Caches/PublicSuffix/public_suffix_list.dat
-- Found Fontconfig: /nix/store/kld68jc4zmliifsvhq8gwrn85zxr8vr4-fontconfig-2.16.2-lib/lib/libfontconfig.so (found version &quot;2.16.2&quot;)
-- Could NOT find unofficial-skia (missing: unofficial-skia_DIR)
-- Checking for modules &#x27;skia=129;skia&#x27;
--   Requested &#x27;skia = 129&#x27; but version of skia is chrome
You may find new versions of skia at https://skia.org/
CMake Error at /nix/store/a94d5zmalqava26y3hqsnj5l11l5kl5y-cmake-3.31.7/share/cmake-3.31/Modules/FindPkgConfig.cmake:645 (message):
  The following required packages were not found:

   - skia=129

Call Stack (most recent call first):
  /nix/store/a94d5zmalqava26y3hqsnj5l11l5kl5y-cmake-3.31.7/share/cmake-3.31/Modules/FindPkgConfig.cmake:873 (_pkg_check_modules_internal)
  Meta/CMake/skia.cmake:42 (pkg_check_modules)
  Libraries/LibGfx/CMakeLists.txt:1 (include)

-- Configuring incomplete, errors occurred!</pre>
