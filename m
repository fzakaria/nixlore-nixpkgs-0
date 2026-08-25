From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] enzyme: 0.0.290 -> 0.0.295
Date: Tue, 25 Aug 2026 21:08:29 +0000
Message-ID: <556536.patch.6cddf1ae8b8d@nixpkgs.nixlore.dev>
In-Reply-To: <556536@nixpkgs.nixlore.dev>
References: <556536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556536/commits/6cddf1ae8b8dfe5c983bd67dcd95dd07c7ec4769
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/enzyme/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/en/enzyme/package.nix b/pkgs/by-name/en/enzyme/package.nix
index f197ceb6a1ce..cfe9f72b7e31 100644
--- a/pkgs/by-name/en/enzyme/package.nix
+++ b/pkgs/by-name/en/enzyme/package.nix
@@ -7,13 +7,13 @@
 }:
 llvmPackages.stdenv.mkDerivation rec {
   pname = "enzyme";
-  version = "0.0.290";
+  version = "0.0.295";
 
   src = fetchFromGitHub {
     owner = "EnzymeAD";
     repo = "Enzyme";
     rev = "v${version}";
-    hash = "sha256-DiGvbBEML3IHogdgyrcRSvGbMfjvufoIcVPeOLw3CPE=";
+    hash = "sha256-3mvz5R2VwINYKxfGADFFYImC2EAUpeMmsGWl/XURzdY=";
   };
 
   postPatch = ''
