From: "Twingate Build Bot" <build-bot@twingate.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] twingate: 2025.175.154516 -> 2025.278.169810
Date: Sun, 05 Oct 2025 12:26:09 +0000
Message-ID: <448834.patch.8b65aee05137@nixpkgs.nixlore.dev>
In-Reply-To: <448834@nixpkgs.nixlore.dev>
References: <448834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448834/commits/8b65aee0513791a183a8b231776849260488a756
X-GitHub-Login: twingate-build-bot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tw/twingate/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tw/twingate/package.nix b/pkgs/by-name/tw/twingate/package.nix
index 4ad686a44c4a..a105868e5f9d 100644
--- a/pkgs/by-name/tw/twingate/package.nix
+++ b/pkgs/by-name/tw/twingate/package.nix
@@ -14,11 +14,11 @@
 
 stdenv.mkDerivation rec {
   pname = "twingate";
-  version = "2025.175.154516";
+  version = "2025.278.169765";
 
   src = fetchurl {
     url = "https://binaries.twingate.com/client/linux/DEB/x86_64/${version}/twingate-amd64.deb";
-    hash = "sha256-WqIG5AUfRxkJ1qzGs6cB/2fe/UUNOZiL5/v9QMXlmK8=";
+    hash = "sha256-3dVXn1p8zRCu8eQvFXXtxXARgAgBrBuSyvEoc7kddoY=";
   };
 
   buildInputs = [
