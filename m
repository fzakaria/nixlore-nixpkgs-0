From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/27] flip-link: prepare for structuredAttrs
Date: Fri, 19 Dec 2025 15:54:43 +0000
Message-ID: <472429.patch.78fc7f7a67a2@nixpkgs.nixlore.dev>
In-Reply-To: <472429@nixpkgs.nixlore.dev>
References: <472429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472429/commits/78fc7f7a67a2318b9c7bb8f9c385595d6428b936
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flip-link/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fl/flip-link/package.nix b/pkgs/by-name/fl/flip-link/package.nix
index 20781ad67400..20cf4ba03f71 100644
--- a/pkgs/by-name/fl/flip-link/package.nix
+++ b/pkgs/by-name/fl/flip-link/package.nix
@@ -23,9 +23,9 @@ rustPlatform.buildRustPackage rec {
 
   checkFlags = [
     # requires embedded toolchains
-    "--skip should_link_example_firmware::case_1_normal"
-    "--skip should_link_example_firmware::case_2_custom_linkerscript"
-    "--skip should_verify_memory_layout"
+    "--skip=should_link_example_firmware::case_1_normal"
+    "--skip=should_link_example_firmware::case_2_custom_linkerscript"
+    "--skip=should_verify_memory_layout"
   ];
 
   meta = {
