From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tomcat10: 10.1.61 -> 10.1.62
Date: Sat, 28 Nov 2026 10:36:12 +0000
Message-ID: <594532.patch.0f3e8512716a@nixpkgs.nixlore.dev>
In-Reply-To: <594532@nixpkgs.nixlore.dev>
References: <594532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594532/commits/0f3e8512716a2748bd2a0c72f851d1abfabca1c6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2f0e746c3c35e30774352d9fa0059a02f8415cbf)
---
 pkgs/servers/http/tomcat/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/http/tomcat/default.nix b/pkgs/servers/http/tomcat/default.nix
index 9150882347d3..7f0345307787 100644
--- a/pkgs/servers/http/tomcat/default.nix
+++ b/pkgs/servers/http/tomcat/default.nix
@@ -72,8 +72,8 @@ in
   };
 
   tomcat10 = common {
-    version = "10.1.61";
-    hash = "sha256-qTQcLtBjmJbrB2AyDEJDCjA775F/g/8+bxYEbzrir3k=";
+    version = "10.1.62";
+    hash = "sha256-xZdXFdIskJ6+8JNGaWI8QEQU9m81pARc0Au2+Z5Fbs8=";
   };
 
   tomcat11 = common {
