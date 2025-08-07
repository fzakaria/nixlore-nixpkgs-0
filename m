From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] airwindows: 0-unstable-2025-07-27 -> 0-unstable-2025-08-03
Date: Thu, 07 Aug 2025 18:58:48 +0000
Message-ID: <431822.patch.7c418dcd9f97@nixpkgs.nixlore.dev>
In-Reply-To: <431822@nixpkgs.nixlore.dev>
References: <431822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431822/commits/7c418dcd9f97c8c938fdb117159f3e35ff0a309f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ai/airwindows/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ai/airwindows/package.nix b/pkgs/by-name/ai/airwindows/package.nix
index f0c14298cdfa..e167f9063865 100644
--- a/pkgs/by-name/ai/airwindows/package.nix
+++ b/pkgs/by-name/ai/airwindows/package.nix
@@ -8,13 +8,13 @@
 }:
 stdenv.mkDerivation {
   pname = "airwindows";
-  version = "0-unstable-2025-07-27";
+  version = "0-unstable-2025-08-03";
 
   src = fetchFromGitHub {
     owner = "airwindows";
     repo = "airwindows";
-    rev = "52565448b14ea481682b4c67cd6f4732fb6bc644";
-    hash = "sha256-VJhxe7hKjECUsyNfX32yGdEX4hkGD3CaO+QnNnXGBhc=";
+    rev = "f4ae8163f28f5b2ba42f2238ac7131f0c55cada0";
+    hash = "sha256-9PghblWAmaJLdDTOaCduX0W0B64771krzPhZJkFhD4s=";
   };
 
   # we patch helpers because honestly im spooked out by where those variables
