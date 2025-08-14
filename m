From: "MonkieeBoi" <danny.pham26425@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] waywall: 0-unstable-2025-02-07 -> 0-unstable-2025-08-03
Date: Thu, 14 Aug 2025 04:43:17 +0000
Message-ID: <433556.patch.7001718ffcc7@nixpkgs.nixlore.dev>
In-Reply-To: <433556@nixpkgs.nixlore.dev>
References: <433556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433556/commits/7001718ffcc712410747e985909ee6189412d446
X-GitHub-Login: MonkieeBoi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/waywall/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wa/waywall/package.nix b/pkgs/by-name/wa/waywall/package.nix
index 35be45e14747..516278c5b3ad 100644
--- a/pkgs/by-name/wa/waywall/package.nix
+++ b/pkgs/by-name/wa/waywall/package.nix
@@ -17,13 +17,13 @@
 }:
 stdenv.mkDerivation {
   pname = "waywall";
-  version = "0-unstable-2025-02-07";
+  version = "0-unstable-2025-08-03";
 
   src = fetchFromGitHub {
     owner = "tesselslate";
     repo = "waywall";
-    rev = "be96e20997c5886af9661d9832b7902aba1e5311";
-    hash = "sha256-77GbBzHjyZuauhl0vlguUS/7jBT4qNjOLYGWBVTPjEY=";
+    rev = "d77f51926a203b7ddfe095971e7c6c740dad0ffc";
+    hash = "sha256-ev/A5ksqmWz6hpwUIoxg2k9BwzE4BNCZO4tpXq790zo=";
   };
 
   nativeBuildInputs = [
