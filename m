From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] tomcat9: 9.0.106 -> 9.0.107
Date: Thu, 24 Jul 2025 09:26:14 +0000
Message-ID: <428001.patch.26d7bf506fcf@nixpkgs.nixlore.dev>
In-Reply-To: <428001@nixpkgs.nixlore.dev>
References: <428001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428001/commits/26d7bf506fcf9c33fbd6de09dfb42a96316a59be
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2025-52434, CVE-2025-52520 and CVE-2025-53506.

https://tomcat.apache.org/security-9.html#Fixed_in_Apache_Tomcat_9.0.107
(cherry picked from commit d1173a321f45053bf131fe11d42d866094335840)
---
 pkgs/servers/http/tomcat/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/http/tomcat/default.nix b/pkgs/servers/http/tomcat/default.nix
index 32db7801aa3a..42efd4d64bd8 100644
--- a/pkgs/servers/http/tomcat/default.nix
+++ b/pkgs/servers/http/tomcat/default.nix
@@ -60,8 +60,8 @@ let
 in
 {
   tomcat9 = common {
-    version = "9.0.106";
-    hash = "sha256-EBMxGWDLyIvm2H75RsaF4WBSoNnRp24109GsQZG44n0=";
+    version = "9.0.107";
+    hash = "sha256-08qgrQpltJMafTrsok5VQc90O6X6nlGr2ls6MdC0hX0=";
   };
 
   tomcat10 = common {
