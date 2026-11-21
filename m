From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] leptosfmt: 0.1.33 -> 0.1.34
Date: Sat, 21 Nov 2026 20:24:39 +0000
Message-ID: <591450.patch.b5ee23bad9a4@nixpkgs.nixlore.dev>
In-Reply-To: <591450@nixpkgs.nixlore.dev>
References: <591450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591450/commits/b5ee23bad9a485fc22916bc7c6bbd934bef57486
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/leptosfmt/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/le/leptosfmt/package.nix b/pkgs/by-name/le/leptosfmt/package.nix
index 6ceab3be2094..5bce9ca1b994 100644
--- a/pkgs/by-name/le/leptosfmt/package.nix
+++ b/pkgs/by-name/le/leptosfmt/package.nix
@@ -8,17 +8,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "leptosfmt";
-  version = "0.1.33";
+  version = "0.1.34";
 
   src = fetchFromGitHub {
     owner = "bram209";
     repo = "leptosfmt";
     tag = finalAttrs.version;
-    hash = "sha256-+trLQFU8oP45xHQ3DsEESQzQX2WpvQcfpgGC9o5ITcY=";
+    hash = "sha256-0LLqjIiqP+/VpmGYifjt5wO5Yh7WCM9QkGOpVauveWk=";
     fetchSubmodules = true;
   };
 
-  cargoHash = "sha256-m9426zuxp9GfbYoljW49BVgetLTqqcqGHCb7I+Yw+bc=";
+  cargoHash = "sha256-Qhcj4NBEcD2FG7PRsiwc/cfSUFwObXizDlNPTPHv848=";
 
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
