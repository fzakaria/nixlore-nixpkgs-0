From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gammaray: 3.3.1 -> 3.4.0
Date: Mon, 09 Mar 2026 20:22:59 +0000
Message-ID: <498342.patch.a5c4b409cdd6@nixpkgs.nixlore.dev>
In-Reply-To: <498342@nixpkgs.nixlore.dev>
References: <498342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498342/commits/a5c4b409cdd6750d64bad578a7999c58138ebb0e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gammaray/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ga/gammaray/package.nix b/pkgs/by-name/ga/gammaray/package.nix
index 5164adb54c2c..8390fee48354 100644
--- a/pkgs/by-name/ga/gammaray/package.nix
+++ b/pkgs/by-name/ga/gammaray/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gammaray";
-  version = "3.3.1";
+  version = "3.4.0";
 
   src = fetchFromGitHub {
     owner = "KDAB";
     repo = finalAttrs.pname;
     tag = "v${finalAttrs.version}";
-    hash = "sha256-CJKb7H77PjPwCGW4fqLSJw1mhSweuFYlDE/7RyVDcT0=";
+    hash = "sha256-sxzYp6+x06cb67f+Mi2hc4kGhYGvIctLGJdjjyGTrjs=";
   };
 
   nativeBuildInputs = [
