From: "stevelr" <stevelr.git@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] doc/release-notes: extra-container 0.17
Date: Tue, 13 Oct 2026 21:55:54 +0000
Message-ID: <573790.patch.4f3b45540412@nixpkgs.nixlore.dev>
In-Reply-To: <573790@nixpkgs.nixlore.dev>
References: <573790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573790/commits/4f3b455404121e1b6875622fa18c491f20546bc3
X-GitHub-Login: stevelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: stevelr <stevelr.git@pm.me>
---
 doc/release-notes/rl-2611.section.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 4a5aea4bedc0..84645ffc8b38 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -283,6 +283,8 @@
 - `swiftpm` is no longer wrapped to include Git to fetch dependencies.
   Users with Git-based dependencies will need to add `git` to their dev shells or include it in their environment if they weren’t already.
 
+- `extra-container` v0.17 now enforces assertions and warnings, and is hosted at [new org/repo extra-container/extra-container](https://github.com/extra-container/extra-container). Full changes: [CHANGELOG](https://github.com/extra-container/extra-container/blob/main/CHANGELOG.md)
+
 - `buildPythonPackage` and `buildPythonApplication` now uses `meta.problems.unsupportedPython` to mark Python packages with unsupported Python interpreters.
   - The `disabled` argument automatically converts to `meta.problems.unsupportedPython` with the default message.
   - Overriding the `passthru.disabled` attribute no longer affects such marks.
