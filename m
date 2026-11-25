From: "NotAShelf" <raf@notashelf.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] doc/release-notes: move the HPX 2.0 entry to 27.05
Date: Wed, 25 Nov 2026 12:44:36 +0000
Message-ID: <593045.patch.c1d22859494a@nixpkgs.nixlore.dev>
In-Reply-To: <593045@nixpkgs.nixlore.dev>
References: <593045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593045/commits/c1d22859494adf55e92e66cbe3cb68dc88bbab71
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: NotAShelf <raf@notashelf.dev>
Change-Id: I567d781a2c0d1dea1a79b1c43b5f40496a6a6964
---
 doc/release-notes/rl-2611.section.md | 2 --
 doc/release-notes/rl-2705.section.md | 2 ++
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 39728f2360d8..2c327fb15103 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -73,8 +73,6 @@
   An existing but unreadable or invalid system bundle does not trigger the fallback.
   Explicit `NIX_SSL_CERT_FILE` and `SSL_CERT_FILE` overrides still take precedence.
 
-- `hpx` has been updated from 1.11.0 to 2.0.0. C++20 is now required, `tag_invoke` customization has been removed, and HPX's senders/receivers implementation has been replaced by [stdexec](https://github.com/NVIDIA/stdexec). See the [upstream release notes](https://docs.hpx.dev/latest/html/releases/whats_new_2_0_0.html).
-
 - `hyperfine` has been updated from 1.21.0 to 2.0.0, which contains several breaking changes:
   - Benchmarked commands are now executed directly instead of through an intermediate shell. Pass `-S`/`--shell=default` to restore the previous behavior.
   - The `--export-json` format has changed (schema version 2); tools consuming the exported JSON must be updated.
diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index b2e18adcdd7d..5592ab3217dc 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -29,6 +29,8 @@
 - `buildDartApplication` and `buildFlutterApplication` now enable `strictDeps` and `structuredAttrs` by default.
   The `extraWrapProgramArgs` argument now expects a list rather than a string.
 
+- `hpx` has been updated from 1.11.0 to 2.0.0. C++20 is now required, `tag_invoke` customization has been removed, and HPX's senders/receivers implementation has been replaced by [stdexec](https://github.com/NVIDIA/stdexec). See the [upstream release notes](https://docs.hpx.dev/latest/html/releases/whats_new_2_0_0.html).
+
 - `suitesparse` no longer builds GraphBLAS, LAGraph and Mongoose. Use `suitesparse-graphblas`, `suitesparse-lagraph` and `mongoose` instead.
 
 - `python3Packages.dmgbuild` has been updated from 1.6.7 to 2.0.0 and replaces `hdiutil` with `diskutil`, requiring macOS 14 or later.
