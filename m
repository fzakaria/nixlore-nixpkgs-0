From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-manager: 0-unstable-2025-08-14 -> 0-unstable-2025-08-24
Date: Sun, 24 Aug 2025 10:17:30 +0000
Message-ID: <436429.patch.9b4b034ad64a@nixpkgs.nixlore.dev>
In-Reply-To: <436429@nixpkgs.nixlore.dev>
References: <436429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436429/commits/9b4b034ad64a9588eda3a2721729eceb48b90a91
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/home-manager/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ho/home-manager/package.nix b/pkgs/by-name/ho/home-manager/package.nix
index 5e04c59a59ef..2822c136d48a 100644
--- a/pkgs/by-name/ho/home-manager/package.nix
+++ b/pkgs/by-name/ho/home-manager/package.nix
@@ -19,14 +19,14 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "home-manager";
-  version = "0-unstable-2025-08-14";
+  version = "0-unstable-2025-08-24";
 
   src = fetchFromGitHub {
     name = "home-manager-source";
     owner = "nix-community";
     repo = "home-manager";
-    rev = "11626a4383b458f8dc5ea3237eaa04e8ab1912f3";
-    hash = "sha256-soZegto0xXzG2zYlu/zjknDHv0Z7tRS5EQs+Z/VRTBg=";
+    rev = "9e3a33c0bcbc25619e540b9dfea372282f8a9740";
+    hash = "sha256-J1i35r4HfNDdPpwL0vOBaZopQudAUVtartEerc1Jryc=";
   };
 
   nativeBuildInputs = [
