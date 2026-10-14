From: "Marcin Rogacki" <rogacki.m@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] doc/release-notes: mention bashly 2.0.0 breaking changes
Date: Wed, 14 Oct 2026 09:21:44 +0000
Message-ID: <573950.patch.4b564e217fb6@nixpkgs.nixlore.dev>
In-Reply-To: <573950@nixpkgs.nixlore.dev>
References: <573950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573950/commits/4b564e217fb643af4c0958fecd7945e7683aaad4
X-GitHub-Login: marcinrogacki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2611.section.md | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 23571f5fa9a8..de3225269420 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -32,6 +32,13 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
+- `bashly` has been updated from 1.4.0 to 2.0.0. Existing applications keep working until they are regenerated. Before regenerating, review the [upgrade guide](https://bashly.dev/upgrading-to-bashly-2.0/):
+  - Completions system is changed https://bashly.dev/advanced/bash-completion
+  - Renamed [settings.enable_bash3_bouncer](https://1-4-0.bashly-book.pages.dev/usage/settings/#enable_bash3_bouncer) to [enable_bash_version_bouncer](https://bashly.dev/usage/settings/#enable_bash_version_bouncer)
+  - Deleted [watch_evented](https://1-4-0.bashly-book.pages.dev/usage/settings/#watch_evented). Evented file watching is no longer supported; Bashly now uses polling.
+
+  See the [upstream changelog](https://github.com/bashly-framework/bashly/blob/master/CHANGELOG.md#v200---2026-09-27) for details.
+
 - `ccl` has been updated from 1.13 to [1.14](https://github.com/Clozure/ccl/releases/tag/v1.14), adding native support for `aarch64-linux` and `aarch64-darwin`.
   The heap image and FASL formats have changed on all platforms; existing FASL files must be recompiled.
 
