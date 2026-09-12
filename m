From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] doc/rl-2705: mention llvm update
Date: Sat, 12 Sep 2026 20:27:59 +0000
Message-ID: <562683.patch.8a177a862f05@nixpkgs.nixlore.dev>
In-Reply-To: <562683@nixpkgs.nixlore.dev>
References: <562683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562683/commits/8a177a862f05b89776aca87e1a8946388346dae1
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2705.section.md | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index 138deded0fc0..d6e54a53ebe7 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -8,6 +8,9 @@
 - Node.js default version has been updated from 24 LTS to 26 LTS.
   This introduces some breaking changes; refer to the [Node.js 26 changelog](https://github.com/nodejs/node/blob/main/doc/changelogs/CHANGELOG_V26.md) for details.
   Node.js 26 no longer ships Corepack, so `nodejs` no longer provides a `corepack` executable; use the standalone `corepack` package instead.
+- LLVM has been updated from 21 to 23.
+  This introduces some backwards‐incompatible changes; see the [upstream release notes](https://releases.llvm.org/) for details.
+
 
 ## Backward Incompatibilities {#sec-nixpkgs-release-27.05-incompatibilities}
 
