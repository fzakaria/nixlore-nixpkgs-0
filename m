From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_3/3]_yaziPlugins.nord:_0-unstable-2026-02-03_=E2=86=92_0?= =?utf-8?q?-unstable-2026-10-23?=
Date: Sat, 24 Oct 2026 04:50:19 +0000
Message-ID: <578169.patch.394c80ffb9d0@nixpkgs.nixlore.dev>
In-Reply-To: <578169@nixpkgs.nixlore.dev>
References: <578169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578169/commits/394c80ffb9d0130d7f1961baf550da828a9af6e4
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compare: https://github.com/stepbrobd/nord.yazi/compare/891f0b3048c21ce48cd73948971ebde7a73b7260...4712015c399cad806572661b0a07b876931e2860
---
 pkgs/by-name/ya/yazi/plugins/nord/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yazi/plugins/nord/default.nix b/pkgs/by-name/ya/yazi/plugins/nord/default.nix
index df5c757e3934..91fff6c3c7e6 100644
--- a/pkgs/by-name/ya/yazi/plugins/nord/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/nord/default.nix
@@ -5,13 +5,13 @@
 }:
 mkYaziPlugin {
   pname = "nord.yazi";
-  version = "0-unstable-2026-02-03";
+  version = "0-unstable-2026-10-23";
 
   src = fetchFromGitHub {
     owner = "stepbrobd";
     repo = "nord.yazi";
-    rev = "891f0b3048c21ce48cd73948971ebde7a73b7260";
-    hash = "sha256-EcHFLYNfK4pOMxZ0anWSDUPmTQoYdAohnVAtn0XSoO8=";
+    rev = "4712015c399cad806572661b0a07b876931e2860";
+    hash = "sha256-ngCrjQg95V7T0BY0VXnASuzSZL4L0NrUlQx1tZc/RkM=";
   };
 
   meta = {
