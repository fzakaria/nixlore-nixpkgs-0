From: "eyjhb" <eyjhbb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 045/100] frida-tools: add eyjhb as maintainer
Date: Tue, 09 Jun 2026 16:12:09 +0000
Message-ID: <529994.patch.d0aef1b2309a@nixpkgs.nixlore.dev>
In-Reply-To: <529994@nixpkgs.nixlore.dev>
References: <529994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529994/commits/d0aef1b2309a60eafc72b38da727fabe330c4c4a
X-GitHub-Login: MBanucu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/frida-tools/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fr/frida-tools/package.nix b/pkgs/by-name/fr/frida-tools/package.nix
index d3a7c64dfc58..d5f814ef072e 100644
--- a/pkgs/by-name/fr/frida-tools/package.nix
+++ b/pkgs/by-name/fr/frida-tools/package.nix
@@ -35,7 +35,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
   meta = {
     description = "Dynamic instrumentation toolkit for developers, reverse-engineers, and security researchers (client tools)";
     homepage = "https://www.frida.re/";
-    maintainers = with lib.maintainers; [ s1341 ];
+    maintainers = with lib.maintainers; [
+      s1341
+      eyjhb
+    ];
     license = with lib.licenses; [
       lgpl2Plus
       wxWindowsException31
