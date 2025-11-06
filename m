From: "Twingate Build Bot" <build-bot@twingate.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] twingate: 2025.175.154516 -> 2025.310.174713
Date: Thu, 06 Nov 2025 14:27:35 +0000
Message-ID: <459157.patch.acab603ad96b@nixpkgs.nixlore.dev>
In-Reply-To: <459157@nixpkgs.nixlore.dev>
References: <459157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459157/commits/acab603ad96b51baa39fbc54dbe56483ff67a6d2
X-GitHub-Login: twingate-build-bot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tw/twingate/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tw/twingate/package.nix b/pkgs/by-name/tw/twingate/package.nix
index 4ad686a44c4a..b3b507d7cc9b 100644
--- a/pkgs/by-name/tw/twingate/package.nix
+++ b/pkgs/by-name/tw/twingate/package.nix
@@ -14,11 +14,11 @@
 
 stdenv.mkDerivation rec {
   pname = "twingate";
-  version = "2025.175.154516";
+  version = "2025.310.174671";
 
   src = fetchurl {
     url = "https://binaries.twingate.com/client/linux/DEB/x86_64/${version}/twingate-amd64.deb";
-    hash = "sha256-WqIG5AUfRxkJ1qzGs6cB/2fe/UUNOZiL5/v9QMXlmK8=";
+    hash = "sha256-ZzOsXpjLBR447Kvo2kwy9y8TRm8Yp3EMlVx6vQU72jQ=";
   };
 
   buildInputs = [
