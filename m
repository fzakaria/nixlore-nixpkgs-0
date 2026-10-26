From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] doc/qt: split qtWrapperArgs properly
Date: Mon, 26 Oct 2026 18:23:48 +0000
Message-ID: <579330.patch.9f4c2fab4661@nixpkgs.nixlore.dev>
In-Reply-To: <579330@nixpkgs.nixlore.dev>
References: <579330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579330/commits/9f4c2fab46618e502a914ba280915acd1b3408f4
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/qt.section.md | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/doc/languages-frameworks/qt.section.md b/doc/languages-frameworks/qt.section.md
index bd1652d9effb..4f502a9dbf16 100644
--- a/doc/languages-frameworks/qt.section.md
+++ b/doc/languages-frameworks/qt.section.md
@@ -44,7 +44,12 @@ Add entries to `qtWrapperArgs` to modify the wrappers created by
 stdenv.mkDerivation {
   # ...
   nativeBuildInputs = [ qt6.wrapQtAppsHook ];
-  qtWrapperArgs = [ "--prefix PATH : /path/to/bin" ];
+  qtWrapperArgs = [
+    "--prefix"
+    "PATH"
+    ":"
+    "/path/to/bin"
+  ];
 }
 ```
 
