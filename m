From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cifs-utils: 7.5 -> 7.9
Date: Tue, 16 Jun 2026 12:37:38 +0000
Message-ID: <532317.patch.ad1671b17489@nixpkgs.nixlore.dev>
In-Reply-To: <532317@nixpkgs.nixlore.dev>
References: <532317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532317/commits/ad1671b174898634296fc922902e3c8106fd537b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ci/cifs-utils/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ci/cifs-utils/package.nix b/pkgs/by-name/ci/cifs-utils/package.nix
index 00ceda07056b..5a2ae033857a 100644
--- a/pkgs/by-name/ci/cifs-utils/package.nix
+++ b/pkgs/by-name/ci/cifs-utils/package.nix
@@ -16,11 +16,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cifs-utils";
-  version = "7.5";
+  version = "7.9";
 
   src = fetchurl {
     url = "https://download.samba.org/pub/linux-cifs/cifs-utils/cifs-utils-${finalAttrs.version}.tar.bz2";
-    sha256 = "sha256-f6zoXj0tXrXnrb0YGt7mdZCX8TWxDW+zC+jgcK9+cFQ=";
+    sha256 = "sha256-nzdQ9AJSCxXCyOtS/Uhd9up35eZv5eOc6KxDhsMsApY=";
   };
 
   nativeBuildInputs = [
