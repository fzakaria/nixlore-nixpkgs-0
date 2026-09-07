From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audacity_4: init at 4.0.0
Date: Mon, 07 Sep 2026 11:24:04 +0000
Message-ID: <559623.c5569895268@nixpkgs.nixlore.dev>
In-Reply-To: <559623@nixpkgs.nixlore.dev>
References: <559623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559623#issuecomment-5569895268
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 559623 --package audacity`
Commit: `dde6cb5b818fa9f6f1f228db3e1ecf24b8ee4369`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- audacity

---

audacity
<pre>-- Found WrapVulkanHeaders: /nix/store/hwrh2gyy4ln4khwmgc5rkqz6jixd2qjc-vulkan-headers-1.4.357.0/include
-- Found Cups: /nix/store/zjm8nm8f2nf77ycwkj1zfncsi6m83bpj-cups-2.4.19-lib/lib/libcups.dylib (found version &quot;2.4.19&quot;)
Detected locale &quot;C&quot; with character encoding &quot;US-ASCII&quot;, which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to &quot;UTF-8&quot; instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
-- Qt version: 6.11.2
-- Setup dependencies
CMake Error at muse_deps/buildtools/resolve.cmake:176 (message):
  [expat] system header &#x27;expat.h&#x27; not found (USE_SYSTEM)
Call Stack (most recent call first):
  muse_deps/buildtools/resolve.cmake:477 (_extdeps_resolve_system)
  muse_deps/buildtools/manifest.cmake:109 (extdeps_resolve)
  muse_deps/buildtools/manifest.cmake:177 (_extdeps_run)
  buildscripts/cmake/DependencyManifest.cmake:1 (require_dep)
  buildscripts/cmake/SetupDependencies.cmake:15 (include)
  CMakeLists.txt:201 (include)

-- Configuring incomplete, errors occurred!</pre>
