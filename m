From: "Zackary Loevseth" <307867630+ZackaryLoevseth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] doc/release-notes: note removal of freeswitch com_g729 module
Date: Sun, 29 Nov 2026 14:40:28 +0000
Message-ID: <595060.patch.0101dcf2e8cc@nixpkgs.nixlore.dev>
In-Reply-To: <595060@nixpkgs.nixlore.dev>
References: <595060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595060/commits/0101dcf2e8cc5c385f336fa0ff706188439a77f9
X-GitHub-Login: ZackaryLoevseth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude (Claude Opus 5.5)
---
 doc/release-notes/rl-2705.section.md | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index e98f6d49afe7..dbe6d13f3e6a 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -9,6 +9,9 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
+- `freeswitch` has been updated to 1.11.4, which removes `mod_com_g729` from its source tree.
+  `codecs.com_g729` is no longer available in the module set passed to `freeswitch.override { modules = ...; }`.
+
 - `nvtopPackages` has been replaced by a single `nvtop` package that supports all GPU families.
   `nvtopPackages.full` and the per-family variants are now deprecated aliases of `nvtop`.
   Use `nvtop.override` to disable the GPU families you don't need, for example `nvtop.override { nvidia = false; }`.
