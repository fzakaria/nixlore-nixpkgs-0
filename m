From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tomcat10: 10.1.57 -> 10.1.61
Date: Thu, 20 Aug 2026 23:01:38 +0000
Message-ID: <554849.patch.61b8cbb6a6ac@nixpkgs.nixlore.dev>
In-Reply-To: <554849@nixpkgs.nixlore.dev>
References: <554849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554849/commits/61b8cbb6a6ac4e9eb4bc5839c697839ebb65bc65
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/tomcat/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/http/tomcat/default.nix b/pkgs/servers/http/tomcat/default.nix
index b0aa20cfbc51..071643de1184 100644
--- a/pkgs/servers/http/tomcat/default.nix
+++ b/pkgs/servers/http/tomcat/default.nix
@@ -72,8 +72,8 @@ in
   };
 
   tomcat10 = common {
-    version = "10.1.57";
-    hash = "sha256-vdVK5WniV0FxSlwn7vhfscG4a/K2CDxyq9U/nHhpUIg=";
+    version = "10.1.61";
+    hash = "sha256-qTQcLtBjmJbrB2AyDEJDCjA775F/g/8+bxYEbzrir3k=";
   };
 
   tomcat11 = common {
