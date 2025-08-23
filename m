From: "Samuel Dionne-Riel" <samuel@dionne-riel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] release notes: Document minimally-breaking change to `makeModulesClosure`
Date: Sat, 23 Aug 2025 22:41:58 +0000
Message-ID: <436304.patch.e0413f783c91@nixpkgs.nixlore.dev>
In-Reply-To: <436304@nixpkgs.nixlore.dev>
References: <436304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436304/commits/e0413f783c91740861156990e548a034a992a6dd
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2511.section.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
index a3a411a52d2b..227a8567d6a8 100644
--- a/doc/release-notes/rl-2511.section.md
+++ b/doc/release-notes/rl-2511.section.md
@@ -59,6 +59,8 @@
 
 - `linux` and all other Linux kernel packages have moved all in-tree kernel modules into a new `modules` output.
 
+- `makeModulesClosure` now fails by default if the resulting output is empty, preventing accidental mishaps when `allowMissing` is used. A new `allowEmpty` argument can be used if this is the desired outcome.
+
 - `webfontkitgenerator` has been renamed to `webfont-bundler`, following the rename of the upstream project.
   The binary name remains `webfontkitgenerator`.
   The `webfontkitgenerator` package is an alias to `webfont-bundler`.
