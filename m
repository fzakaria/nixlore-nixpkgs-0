From: =?utf-8?q?Gediminas_Lele=C5=A1ius?= <g@lelesius.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kbdd: unstable-2021-04-26 -> unstable-2025-08-10
Date: Sat, 09 May 2026 22:19:21 +0000
Message-ID: <518514.patch.3698ffb7945d@nixpkgs.nixlore.dev>
In-Reply-To: <518514@nixpkgs.nixlore.dev>
References: <518514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518514/commits/3698ffb7945d166ce67aed997f9595a2fe7d547e
X-GitHub-Login: gediminasel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kb/kbdd/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/kb/kbdd/package.nix b/pkgs/by-name/kb/kbdd/package.nix
index e83b8864ba0f..04cd6f5eb1eb 100644
--- a/pkgs/by-name/kb/kbdd/package.nix
+++ b/pkgs/by-name/kb/kbdd/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation {
   pname = "kbdd";
-  version = "unstable-2021-04-26";
+  version = "unstable-2025-08-10";
 
   src = fetchFromGitHub {
     owner = "qnikst";
     repo = "kbdd";
-    rev = "3145099e1fbbe65b27678be72465aaa5b5872874";
-    sha256 = "1gzcjnflgdqnjgphiqpzwbcx60hm0h2cprncm7i8xca3ln5q6ba1";
+    rev = "b87e44afd5859157245eee22b11827605bfa09b9";
+    sha256 = "sha256-cbMcB6jgssfMUjemBOiE06zJK2TbzOWt1Rvt41V33Mo=";
   };
 
   nativeBuildInputs = [
