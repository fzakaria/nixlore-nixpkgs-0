From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libgeneral: 92 -> 93
Date: Tue, 17 Nov 2026 05:05:35 +0000
Message-ID: <589327.patch.3a6ce6cf7bcb@nixpkgs.nixlore.dev>
In-Reply-To: <589327@nixpkgs.nixlore.dev>
References: <589327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589327/commits/3a6ce6cf7bcb3ef854cd94e9439afab576d12411
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libgeneral/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libgeneral/package.nix b/pkgs/by-name/li/libgeneral/package.nix
index ac172aaa5d38..a15d3b9b0ea9 100644
--- a/pkgs/by-name/li/libgeneral/package.nix
+++ b/pkgs/by-name/li/libgeneral/package.nix
@@ -10,13 +10,13 @@
 }:
 clangStdenv.mkDerivation (finalAttrs: {
   pname = "libgeneral";
-  version = "92";
+  version = "93";
 
   src = fetchFromGitHub {
     owner = "tihmstar";
     repo = "libgeneral";
     tag = finalAttrs.version;
-    hash = "sha256-H+t1AN0frc9W269XrkuJRF2U/D7+Cuph5kOZyzJARVU=";
+    hash = "sha256-Htz3SdYcURolqBm4coa16JMHOb6RgIQaPCkLo6/GM5g=";
   };
 
   # Do not depend on git to calculate version, instead
