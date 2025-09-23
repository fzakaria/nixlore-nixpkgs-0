From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dircolors-solarized: 0-unstable-2025-08-01 -> 0-unstable-2025-09-22
Date: Tue, 23 Sep 2025 09:36:19 +0000
Message-ID: <445478.patch.f13b7a86f688@nixpkgs.nixlore.dev>
In-Reply-To: <445478@nixpkgs.nixlore.dev>
References: <445478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445478/commits/f13b7a86f6888c786dcc52c42a66c9427e9eb68a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/dircolors-solarized/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/di/dircolors-solarized/package.nix b/pkgs/by-name/di/dircolors-solarized/package.nix
index 594910b05728..c4cf38dcdc6d 100644
--- a/pkgs/by-name/di/dircolors-solarized/package.nix
+++ b/pkgs/by-name/di/dircolors-solarized/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation {
   pname = "dircolors-solarized";
-  version = "0-unstable-2025-08-01";
+  version = "0-unstable-2025-09-22";
 
   src = fetchFromGitHub {
     owner = "seebi";
     repo = "dircolors-solarized";
-    rev = "13c1af03d398f46957e22cec6b001e5663ed473e";
-    hash = "sha256-abaFq/8+UAQLfbzCuFH2uglN8ugafTp2Evk4+dchylo=";
+    rev = "38971d217512a23391139fcee2a520eba7cddf37";
+    hash = "sha256-UlSbg3njsVV7+Dlu5CXAmz7BcyihDIVwiWFzV157RSw=";
   };
 
   dontBuild = true;
