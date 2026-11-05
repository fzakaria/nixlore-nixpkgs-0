From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] publii: 0.48.1 -> 0.48.2
Date: Thu, 05 Nov 2026 12:51:20 +0000
Message-ID: <583603.patch.ac54cde6d637@nixpkgs.nixlore.dev>
In-Reply-To: <583603@nixpkgs.nixlore.dev>
References: <583603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583603/commits/ac54cde6d6372a578051cf70b541feefb2fb21da
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pu/publii/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pu/publii/package.nix b/pkgs/by-name/pu/publii/package.nix
index c3dee3541837..22c39fe89747 100644
--- a/pkgs/by-name/pu/publii/package.nix
+++ b/pkgs/by-name/pu/publii/package.nix
@@ -32,11 +32,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "publii";
-  version = "0.48.1";
+  version = "0.48.2";
 
   src = fetchurl {
     url = "https://getpublii.com/download/Publii-${finalAttrs.version}.deb";
-    hash = "sha256-PUE0ZgazNwanmLmr3qd6t2eRJFQF9SwSMGQbuahu6oI=";
+    hash = "sha256-WRC6arcO8cipJzRMWiHjdXDERS/HggWcjhDNsP8PJT8=";
   };
 
   dontConfigure = true;
