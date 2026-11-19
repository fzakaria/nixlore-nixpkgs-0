From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tomcat9: 9.0.120 -> 9.0.123
Date: Thu, 19 Nov 2026 06:21:11 +0000
Message-ID: <590237.patch.4617fc3b3509@nixpkgs.nixlore.dev>
In-Reply-To: <590237@nixpkgs.nixlore.dev>
References: <590237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590237/commits/4617fc3b350946cf2d0eaab0cd011015e65ad804
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b368535fac7ae8424bfae9fce112f95d0c28d0d5)
---
 pkgs/servers/http/tomcat/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/http/tomcat/default.nix b/pkgs/servers/http/tomcat/default.nix
index e4e72f1d7741..fce5d662b3f3 100644
--- a/pkgs/servers/http/tomcat/default.nix
+++ b/pkgs/servers/http/tomcat/default.nix
@@ -60,8 +60,8 @@ let
 in
 {
   tomcat9 = common {
-    version = "9.0.120";
-    hash = "sha256-HevX6bz17tjIpyccn6r2mfSUGoOZLaxa2BSg52fOXiY=";
+    version = "9.0.123";
+    hash = "sha256-/HgKaFIP868/IPlyvAOjk4THZu1obdaFk/oG0JjtpDc=";
   };
 
   tomcat10 = common {
