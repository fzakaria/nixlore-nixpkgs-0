From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnustep-libobjc: 2.2.1 -> 2.3
Date: Tue, 16 Sep 2025 20:29:41 +0000
Message-ID: <443562.patch.4d5c2eeafdce@nixpkgs.nixlore.dev>
In-Reply-To: <443562@nixpkgs.nixlore.dev>
References: <443562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443562/commits/4d5c2eeafdced187423382b61049f65816eac453
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnustep-libobjc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gn/gnustep-libobjc/package.nix b/pkgs/by-name/gn/gnustep-libobjc/package.nix
index 1184eddcc058..ed28935cf88a 100644
--- a/pkgs/by-name/gn/gnustep-libobjc/package.nix
+++ b/pkgs/by-name/gn/gnustep-libobjc/package.nix
@@ -8,13 +8,13 @@
 
 clangStdenv.mkDerivation (finalAttrs: {
   pname = "gnustep-libobjc";
-  version = "2.2.1";
+  version = "2.3";
 
   src = fetchFromGitHub {
     owner = "gnustep";
     repo = "libobjc2";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+NP214bbisk7dCFAHaxnhNOfC/0bZLp8Dd2A9F2vK+s=";
+    hash = "sha256-C7Dwqp5ewtBhuIyfNZmjhGSCBod3xM9KfUXZgHmvIB0=";
     fetchSubmodules = true;
   };
 
