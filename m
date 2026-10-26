From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] doc/qt: split qtWrapperArgs properly in example
Date: Mon, 26 Oct 2026 19:16:06 +0000
Message-ID: <579353.patch.a64121481173@nixpkgs.nixlore.dev>
In-Reply-To: <579353@nixpkgs.nixlore.dev>
References: <579353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579353/commits/a6412148117350c86718c0a0213b8b87504f3523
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
 
