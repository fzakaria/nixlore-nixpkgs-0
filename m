From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dircolors-solarized: 0-unstable-2025-02-03 -> 0-unstable-2025-08-01
Date: Mon, 04 Aug 2025 03:40:07 +0000
Message-ID: <430816.patch.da84c514d6bd@nixpkgs.nixlore.dev>
In-Reply-To: <430816@nixpkgs.nixlore.dev>
References: <430816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430816/commits/da84c514d6bdb17e589f84f823527cb417332137
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/dircolors-solarized/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/di/dircolors-solarized/package.nix b/pkgs/by-name/di/dircolors-solarized/package.nix
index 3b02cd7adbcd..594910b05728 100644
--- a/pkgs/by-name/di/dircolors-solarized/package.nix
+++ b/pkgs/by-name/di/dircolors-solarized/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation {
   pname = "dircolors-solarized";
-  version = "0-unstable-2025-02-03";
+  version = "0-unstable-2025-08-01";
 
   src = fetchFromGitHub {
     owner = "seebi";
     repo = "dircolors-solarized";
-    rev = "52bfa164e4388ee232f6a9235f62e8482e1f1767";
-    hash = "sha256-+2t9OsyD9QkamsFbgmgehBrfszBQmv1Y0C94T4g16GI=";
+    rev = "13c1af03d398f46957e22cec6b001e5663ed473e";
+    hash = "sha256-abaFq/8+UAQLfbzCuFH2uglN8ugafTp2Evk4+dchylo=";
   };
 
   dontBuild = true;
