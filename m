From: "Alex Novak" <alex@alexnovak.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go_1_25: 1.25.4 -> 1.25.5
Date: Tue, 16 Dec 2025 01:37:03 +0000
Message-ID: <471218.patch.7759e81db66f@nixpkgs.nixlore.dev>
In-Reply-To: <471218@nixpkgs.nixlore.dev>
References: <471218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471218/commits/7759e81db66f5bbd2fc365b9e60a494dd921dac4
X-GitHub-Login: alexnovak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/go/1.25.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/go/1.25.nix b/pkgs/development/compilers/go/1.25.nix
index fe7dba89c6b8..acc8569de85c 100644
--- a/pkgs/development/compilers/go/1.25.nix
+++ b/pkgs/development/compilers/go/1.25.nix
@@ -25,11 +25,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "go";
-  version = "1.25.4";
+  version = "1.25.5";
 
   src = fetchurl {
     url = "https://go.dev/dl/go${finalAttrs.version}.src.tar.gz";
-    hash = "sha256-FgBDt/F7bWC1A2lDaRf9qNUDRkC6Oa4kMca5WoicyYw=";
+    hash = "sha256-IqX9CpHvzSihsFNxBrmVmygEth9Zw3WLUejlQpwalU8=";
   };
 
   strictDeps = true;
