From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wireshark: 4.4.7 -> 4.4.12
Date: Sun, 07 Dec 2025 22:05:55 +0000
Message-ID: <468806.patch.994493dd51d9@nixpkgs.nixlore.dev>
In-Reply-To: <468806@nixpkgs.nixlore.dev>
References: <468806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468806/commits/994493dd51d9d5babd837114b058d75a4911e485
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2025-13674, CVE-2025-13499, CVE-2025-13945,
CVE-2025-13946, CVE-2025-9817 and CVE-2025-11626.
https://www.wireshark.org/security/wnpa-sec-2025-05.html
https://www.wireshark.org/security/wnpa-sec-2025-06.html
https://www.wireshark.org/security/wnpa-sec-2025-07.html
https://www.wireshark.org/security/wnpa-sec-2025-08.html
https://www.wireshark.org/security/wnpa-sec-2025-03.html
https://www.wireshark.org/security/wnpa-sec-2025-04.html

https://www.wireshark.org/docs/relnotes/wireshark-4.4.8
https://www.wireshark.org/docs/relnotes/wireshark-4.4.9
https://www.wireshark.org/docs/relnotes/wireshark-4.4.10
https://www.wireshark.org/docs/relnotes/wireshark-4.4.11
https://www.wireshark.org/docs/relnotes/wireshark-4.4.12

Not-cherry-picked-because: unstable is using 4.6.x branch.
---
 pkgs/applications/networking/sniffers/wireshark/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/sniffers/wireshark/default.nix b/pkgs/applications/networking/sniffers/wireshark/default.nix
index ae149b71da81..bd3dcd1b380a 100644
--- a/pkgs/applications/networking/sniffers/wireshark/default.nix
+++ b/pkgs/applications/networking/sniffers/wireshark/default.nix
@@ -56,7 +56,7 @@ assert withQt -> qt6 != null;
 
 stdenv.mkDerivation rec {
   pname = "wireshark-${if withQt then "qt" else "cli"}";
-  version = "4.4.7";
+  version = "4.4.12";
 
   outputs = [
     "out"
@@ -67,7 +67,7 @@ stdenv.mkDerivation rec {
     repo = "wireshark";
     owner = "wireshark";
     rev = "v${version}";
-    hash = "sha256-9h25vfjw8QIrRZ6APTsvhW4D5O6fkhkiy/1bj7hGwwY=";
+    hash = "sha256-La7bRS++RN/Glj6lUKUww47bmmQpzULimpxmDilnEpM=";
   };
 
   patches = [
