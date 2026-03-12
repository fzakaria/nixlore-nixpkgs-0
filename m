From: "System administrator" <root@jonquille.jonquille>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] jmc2obj: 126 -> 128
Date: Thu, 12 Mar 2026 15:59:48 +0000
Message-ID: <499297.patch.744a1077c9fa@nixpkgs.nixlore.dev>
In-Reply-To: <499297@nixpkgs.nixlore.dev>
References: <499297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499297/commits/744a1077c9fa4483be03ac107f578a18d77cbd02
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jm/jmc2obj/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/jm/jmc2obj/package.nix b/pkgs/by-name/jm/jmc2obj/package.nix
index f9d5aeaddee1..10e2d0612758 100644
--- a/pkgs/by-name/jm/jmc2obj/package.nix
+++ b/pkgs/by-name/jm/jmc2obj/package.nix
@@ -9,16 +9,16 @@
 
 maven.buildMavenPackage rec {
   pname = "j-mc-2-obj";
-  version = "126";
+  version = "128";
 
   src = fetchFromGitHub {
     owner = "jmc2obj";
     repo = "j-mc-2-obj";
     rev = version;
-    hash = "sha256-c0qLryv9Gx9BlKXmwSKkK5/v3Wypny841htNfsNNxpg=";
+    hash = "sha256-3+vH1pGJ6I4oobb2vk+J5GrOQrSLNoCuBIC9OsWYCj0=";
   };
 
-  mvnHash = "sha256-ya8E/6tOxyW+AO7v9p0dg72qFpQjWwvntZOw+TEKq0k=";
+  mvnHash = "sha256-ZU/5RGujCdmlBuxtHDaBpF/54e8W/Kca+2jtTudMXWo=";
 
   mvnParameters = "-Dmaven.gitcommitid.skip=true";
 
