From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] med: 3.10.1 -> 4.0.0
Date: Fri, 17 Apr 2026 01:51:24 +0000
Message-ID: <510762.patch.597e4fcc2fd3@nixpkgs.nixlore.dev>
In-Reply-To: <510762@nixpkgs.nixlore.dev>
References: <510762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510762/commits/597e4fcc2fd3bad83e46c8916a3b49fb0943f9cd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/med/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/me/med/package.nix b/pkgs/by-name/me/med/package.nix
index 59a323ba595d..26ae7b41fd6a 100644
--- a/pkgs/by-name/me/med/package.nix
+++ b/pkgs/by-name/me/med/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "med";
-  version = "3.10.1";
+  version = "4.0.0";
 
   src = fetchFromGitHub {
     owner = "allencch";
     repo = "med";
     rev = finalAttrs.version;
-    hash = "sha256-m2lVRSNaklB0Xfqgtyc0lNWXfTD8wTWsE06eGv4FOBE=";
+    hash = "sha256-BUo/tzfuQmoIf8ofi0rvpXiMroOcoaaeNxyfYEVV8hw=";
   };
 
   nativeBuildInputs = [
