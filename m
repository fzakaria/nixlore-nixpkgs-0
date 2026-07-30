From: "nicoo" <nicoo@debian.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_mindustry:_159.3_=E2=86=92_159.7?=
Date: Thu, 30 Jul 2026 16:23:25 +0000
Message-ID: <547447.patch.065a68a116e8@nixpkgs.nixlore.dev>
In-Reply-To: <547447@nixpkgs.nixlore.dev>
References: <547447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547447/commits/065a68a116e84868a88bf9fd9fd43fb5c7574551
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #544566, #542111
---
 pkgs/by-name/mi/mindustry/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mi/mindustry/package.nix b/pkgs/by-name/mi/mindustry/package.nix
index 3424bfb6afbb..250160cf647a 100644
--- a/pkgs/by-name/mi/mindustry/package.nix
+++ b/pkgs/by-name/mi/mindustry/package.nix
@@ -38,7 +38,7 @@
 
 let
   pname = "mindustry";
-  version = "159.3";
+  version = "159.7";
   buildVersion = makeBuildVersion version;
 
   jdk = jdk17;
@@ -48,14 +48,14 @@ let
     owner = "Anuken";
     repo = "Mindustry";
     tag = "v${version}";
-    hash = "sha256-i29EbiKBVWab9YJWPWeVFQLLvRcigvHJPc7803A5e6g=";
+    hash = "sha256-Kj/7lmX23/lMmvrSdEjXN+/jY2Vs5cdUMpcfP4yUMJ0=";
   };
   Arc = fetchFromGitHub {
     name = "Arc-source";
     owner = "Anuken";
     repo = "Arc";
     tag = "v${version}";
-    hash = "sha256-1HEPON+cfsPYhPtYwVhj7zrc7fMdwpOA6H2r8yp4erE=";
+    hash = "sha256-CN7LX3vz8PAckRzC58BgiHJ2o/sfJUSsP3t4yYDmgRE=";
   };
   soloud = fetchFromGitHub {
     owner = "Anuken";
