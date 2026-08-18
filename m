From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tomcat: 11.0.24 -> 11.0.26
Date: Tue, 18 Aug 2026 20:41:07 +0000
Message-ID: <554056.patch.6fed51a7a3d1@nixpkgs.nixlore.dev>
In-Reply-To: <554056@nixpkgs.nixlore.dev>
References: <554056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554056/commits/6fed51a7a3d1f4a013ad42d1f636a813d821b801
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/tomcat/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/http/tomcat/default.nix b/pkgs/servers/http/tomcat/default.nix
index b0aa20cfbc51..d24db5b2ea22 100644
--- a/pkgs/servers/http/tomcat/default.nix
+++ b/pkgs/servers/http/tomcat/default.nix
@@ -77,7 +77,7 @@ in
   };
 
   tomcat11 = common {
-    version = "11.0.24";
-    hash = "sha256-EO/tkL8zARSvZieeQ9zyEez897iOYYdXlUrIgylgDLo=";
+    version = "11.0.26";
+    hash = "sha256-a2rHnBVwfR0r9UxpixoZwEbCGlb8jd+CoIRcxU32gyQ=";
   };
 }
