From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] abseil-cpp_202407: 20240722.1 -> 20240722.2
Date: Fri, 13 Feb 2026 23:27:01 +0000
Message-ID: <490258.patch.8ff4998cd98d@nixpkgs.nixlore.dev>
In-Reply-To: <490258@nixpkgs.nixlore.dev>
References: <490258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490258/commits/8ff4998cd98dae056283291c8d2d147f412349e2
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/abseil/abseil-cpp/compare/20240722.1...20240722.2

Changelog: https://github.com/abseil/abseil-cpp/releases/tag/20240722.2
---
 pkgs/development/libraries/abseil-cpp/202407.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/abseil-cpp/202407.nix b/pkgs/development/libraries/abseil-cpp/202407.nix
index d8c0d3ef08b7..5a59ef370eaf 100644
--- a/pkgs/development/libraries/abseil-cpp/202407.nix
+++ b/pkgs/development/libraries/abseil-cpp/202407.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "abseil-cpp";
-  version = "20240722.1";
+  version = "20240722.2";
 
   src = fetchFromGitHub {
     owner = "abseil";
     repo = "abseil-cpp";
     tag = finalAttrs.version;
-    hash = "sha256-ir4hG2VIPv3se7JfWqCM/siLqFEFkmhMW/IGCocy6Pc=";
+    hash = "sha256-PuS7MLwi824c4z4Cubh029DEUVYSNPD3MwCDsgzsp3Y=";
   };
 
   patches = [
