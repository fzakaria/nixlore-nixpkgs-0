From: "Xiangyan Sun" <wishstudio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] x2x: unstable-2023-04-30 -> 1.30-unstable-2025-02-17
Date: Sat, 18 Apr 2026 19:35:33 +0000
Message-ID: <511216.patch.71600138d1df@nixpkgs.nixlore.dev>
In-Reply-To: <511216@nixpkgs.nixlore.dev>
References: <511216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511216/commits/71600138d1df554c4f22f126db68464acb24b0c3
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/x2/x2x/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/x2/x2x/package.nix b/pkgs/by-name/x2/x2x/package.nix
index 51466f358818..6c276de0158c 100644
--- a/pkgs/by-name/x2/x2x/package.nix
+++ b/pkgs/by-name/x2/x2x/package.nix
@@ -12,19 +12,20 @@
 
 stdenv.mkDerivation {
   pname = "x2x";
-  version = "unstable-2023-04-30";
+  version = "1.30-unstable-2025-02-17";
 
   src = fetchFromGitHub {
     owner = "dottedmag";
     repo = "x2x";
-    rev = "53692798fa0e991e0dd67cdf8e8126158d543d08";
-    hash = "sha256-FUl2z/Yz9uZlUu79LHdsXZ6hAwSlqwFV35N+GYDNvlQ=";
+    rev = "08842516fa443a2cf799c6372f83466062f612c9";
+    hash = "sha256-0ZVpG4ZrygrFZ0mVmNLWWdyqM43LtQPGwvZZPC92zuY=";
   };
 
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
   ];
+
   buildInputs = [
     libx11
     libxtst
