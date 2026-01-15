From: "Anthony Rabbito" <arabbito@coreweave.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go: 1.25.5 -> 1.25.6
Date: Thu, 15 Jan 2026 20:07:41 +0000
Message-ID: <480464.patch.9497c2d0ef63@nixpkgs.nixlore.dev>
In-Reply-To: <480464@nixpkgs.nixlore.dev>
References: <480464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480464/commits/9497c2d0ef6366e5c41bf56287ca3b516ecf7489
X-GitHub-Login: anthr76
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anthony Rabbito <arabbito@coreweave.com>
---
 pkgs/development/compilers/go/1.25.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/go/1.25.nix b/pkgs/development/compilers/go/1.25.nix
index acc8569de85c..7e7601780142 100644
--- a/pkgs/development/compilers/go/1.25.nix
+++ b/pkgs/development/compilers/go/1.25.nix
@@ -25,11 +25,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "go";
-  version = "1.25.5";
+  version = "1.25.6";
 
   src = fetchurl {
     url = "https://go.dev/dl/go${finalAttrs.version}.src.tar.gz";
-    hash = "sha256-IqX9CpHvzSihsFNxBrmVmygEth9Zw3WLUejlQpwalU8=";
+    hash = "sha256-WMv3ceRNdt5vVtGeM7d9dFoeSJNAkih15GWFuXXCsFk=";
   };
 
   strictDeps = true;
