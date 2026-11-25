From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] xepub: 1.0.5 -> 1.0.6
Date: Wed, 25 Nov 2026 13:00:37 +0000
Message-ID: <593056.patch.559db6cadfdf@nixpkgs.nixlore.dev>
In-Reply-To: <593056@nixpkgs.nixlore.dev>
References: <593056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593056/commits/559db6cadfdf5298ff116c33abc67c95e75293ae
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/xapp-project/xepub/compare/1.0.5...1.0.6
---
 pkgs/by-name/xe/xepub/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xe/xepub/package.nix b/pkgs/by-name/xe/xepub/package.nix
index 540d0e3aad0b..c0a8aa53f663 100644
--- a/pkgs/by-name/xe/xepub/package.nix
+++ b/pkgs/by-name/xe/xepub/package.nix
@@ -17,13 +17,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xepub";
-  version = "1.0.5";
+  version = "1.0.6";
 
   src = fetchFromGitHub {
     owner = "xapp-project";
     repo = "xepub";
     tag = finalAttrs.version;
-    hash = "sha256-q4Pn1nAvci2SKXCLue2LsZXFVk/1Cpp2Wk2+qcyDvPc=";
+    hash = "sha256-XmnpOZ9h4QF2tt2vHk0uIYA/cAjpoLnBCpuvVYwnMQo=";
   };
 
   strictDeps = true;
