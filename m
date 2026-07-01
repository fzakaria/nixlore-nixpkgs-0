From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] doc/manual: move language chapter out of build-helpers
Date: Wed, 01 Jul 2026 16:13:11 +0000
Message-ID: <537480.patch.6709a9189492@nixpkgs.nixlore.dev>
In-Reply-To: <537480@nixpkgs.nixlore.dev>
References: <537480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537480/commits/6709a91894926e4de1240b2e258f1c1c8a009673
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Packaging is a first class concern and should live as toplevel navigation entry
---
 doc/build-helpers.md | 1 -
 doc/manual.md.in     | 4 ++++
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/doc/build-helpers.md b/doc/build-helpers.md
index f11deafdc24d..8b38a79ceff4 100644
--- a/doc/build-helpers.md
+++ b/doc/build-helpers.md
@@ -25,6 +25,5 @@ build-helpers/dev-shell-tools.chapter.md
 build-helpers/special.md
 build-helpers/images.md
 hooks/index.md
-languages-frameworks/index.md
 packages/index.md
 ```
diff --git a/doc/manual.md.in b/doc/manual.md.in
index 8d75d0fe459e..dbfa6591dbc1 100644
--- a/doc/manual.md.in
+++ b/doc/manual.md.in
@@ -17,6 +17,10 @@ contributing.md
 interoperability.md
 ```
 
+```{=include=} chapters
+languages-frameworks/index.md
+```
+
 ```{=include=} appendix html:into-file=//release-notes.html
 release-notes/release-notes.md
 ```
