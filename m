From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tomcat10: 10.1.50 -> 10.1.52
Date: Fri, 30 Jan 2026 22:56:19 +0000
Message-ID: <485496.patch.8ee84d15ac83@nixpkgs.nixlore.dev>
In-Reply-To: <485496@nixpkgs.nixlore.dev>
References: <485496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485496/commits/8ee84d15ac834b5c7d49b2b15efc2178205c27ec
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6ae3664e0cf3af61727c7c09d22d8a1ccd922110)
---
 pkgs/servers/http/tomcat/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/http/tomcat/default.nix b/pkgs/servers/http/tomcat/default.nix
index 241319fe01aa..6e0ef6943834 100644
--- a/pkgs/servers/http/tomcat/default.nix
+++ b/pkgs/servers/http/tomcat/default.nix
@@ -65,8 +65,8 @@ in
   };
 
   tomcat10 = common {
-    version = "10.1.50";
-    hash = "sha256-90+fGnrCz27u3ixQ9FCI2cPlX3fVd3+fcDPtPUPvUpw=";
+    version = "10.1.52";
+    hash = "sha256-XTWDBhCF1BLVEyo2xUIq2WrcjVvVhpAT1wepIGlslFc=";
   };
 
   tomcat11 = common {
