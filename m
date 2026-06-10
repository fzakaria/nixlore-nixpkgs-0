From: "Katsumi Takeuchi" <contact@hibi.day>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] blesh: 0.4.0-devel3-unstable-2026-03-10 -> 0.4.0-devel3-unstable-2026-05-28
Date: Wed, 10 Jun 2026 14:05:30 +0000
Message-ID: <530376.patch.51c2ff341a00@nixpkgs.nixlore.dev>
In-Reply-To: <530376@nixpkgs.nixlore.dev>
References: <530376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530376/commits/51c2ff341a00095efd1cf7b315529a345937ff39
X-GitHub-Login: recutita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blesh/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bl/blesh/package.nix b/pkgs/by-name/bl/blesh/package.nix
index cb50132b7b39..2c73550db045 100644
--- a/pkgs/by-name/bl/blesh/package.nix
+++ b/pkgs/by-name/bl/blesh/package.nix
@@ -10,14 +10,14 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "blesh";
-  version = "0.4.0-devel3-unstable-2026-03-10";
+  version = "0.4.0-devel3-unstable-2026-05-28";
 
   src = fetchFromGitHub {
     owner = "akinomyoga";
     repo = "ble.sh";
-    rev = "b99cadb4520a1fdec0067fdc007b39cc905ecbad";
+    rev = "f38850cb0add16f110341a517ff7c849adb43e57";
     fetchSubmodules = true;
-    hash = "sha256-LXDow/4yv3V0Liy12bXQ1qwO5z4u0equRO9xeJaDaWo=";
+    hash = "sha256-EtOCZvUkzstXaT7N9qe+oT7+7ExlREsobzY+ylNy/7Y=";
   };
 
   nativeBuildInputs = [
