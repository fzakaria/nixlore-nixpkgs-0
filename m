From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] linuxPackages.rtw88: 0-unstable-2025-07-13 -> 0-unstable-2025-08-09
Date: Sat, 30 Aug 2025 16:16:20 +0000
Message-ID: <438661.patch.85e2a8bcb9fd@nixpkgs.nixlore.dev>
In-Reply-To: <438661@nixpkgs.nixlore.dev>
References: <438661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438661/commits/85e2a8bcb9fd1433b3f0a91cb6a57bae6ef99758
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 533f8105e16eb346916de5e2f8ebf5bd74531cf5)
---
 pkgs/os-specific/linux/rtw88/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/rtw88/default.nix b/pkgs/os-specific/linux/rtw88/default.nix
index 0f2e47595e9a..f501e5c6a317 100644
--- a/pkgs/os-specific/linux/rtw88/default.nix
+++ b/pkgs/os-specific/linux/rtw88/default.nix
@@ -12,13 +12,13 @@ let
 in
 stdenv.mkDerivation {
   pname = "rtw88";
-  version = "0-unstable-2025-07-13";
+  version = "0-unstable-2025-08-09";
 
   src = fetchFromGitHub {
     owner = "lwfinger";
     repo = "rtw88";
-    rev = "fa96fd4c014fa528d1fa50318e97aa71bf4f473c";
-    hash = "sha256-KFozxbpw6HJhbL5QLnGkKEBAbeEiHrhSJUMAcbM+lX4=";
+    rev = "52072d874840f28c247b27f5d799f2c5c88a7e61";
+    hash = "sha256-Lu3ol0iKfM9/SJ5lieh4A28h02Stc971ZypfiB2BWJ0=";
   };
 
   nativeBuildInputs = kernel.moduleBuildDependencies;
