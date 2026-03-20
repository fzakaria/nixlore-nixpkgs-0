From: "kilyanni" <github@nkilian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] intel-oneapi.hpc: 2025.2.1.44 -> 2025.3.1.55
Date: Fri, 20 Mar 2026 22:07:14 +0000
Message-ID: <501780.patch.2f7339e916a1@nixpkgs.nixlore.dev>
In-Reply-To: <501780@nixpkgs.nixlore.dev>
References: <501780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501780/commits/2f7339e916a1b5c2cb4b4c4a2fbe2f41640029ba
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/intel-oneapi/hpc.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/intel-oneapi/hpc.nix b/pkgs/development/libraries/intel-oneapi/hpc.nix
index ff486ae8fde8..509af247eea8 100644
--- a/pkgs/development/libraries/intel-oneapi/hpc.nix
+++ b/pkgs/development/libraries/intel-oneapi/hpc.nix
@@ -30,14 +30,14 @@ intel-oneapi.mkIntelOneApi (finalAttrs: {
   pname = "intel-oneapi-hpc-toolkit";
 
   src = fetchurl {
-    url = "https://registrationcenter-download.intel.com/akdlm/IRC_NAS/2d2a6686-ff06-44ce-baf0-ab84f8dafa89/intel-oneapi-hpc-toolkit-2025.2.1.44_offline.sh";
-    hash = "sha256-SC0eDu4TGf9bZB8aAX4AnIvguTpP0afOj9JqA63QSPs=";
+    url = "https://registrationcenter-download.intel.com/akdlm/IRC_NAS/f59a79aa-4a6e-46e8-a6c2-be04bb13f274/intel-oneapi-hpc-toolkit-2025.3.1.55_offline.sh";
+    hash = "sha256-NwLR7OWzmKYM05BZ2U7IZI+3IBnb0wiUgF+vHrX0Tro=";
   };
 
   versionYear = "2025";
-  versionMajor = "2";
+  versionMajor = "3";
   versionMinor = "1";
-  versionRel = "44";
+  versionRel = "55";
 
   inherit components;
 
