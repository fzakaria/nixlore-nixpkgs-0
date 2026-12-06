From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uefitool: A76 -> A77
Date: Sun, 06 Dec 2026 13:43:42 +0000
Message-ID: <598311.patch.34e658686967@nixpkgs.nixlore.dev>
In-Reply-To: <598311@nixpkgs.nixlore.dev>
References: <598311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598311/commits/34e658686967cb7300cd469eef9188299a8682f9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/uefitool/new-engine.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/system/uefitool/new-engine.nix b/pkgs/tools/system/uefitool/new-engine.nix
index b40c8e99b561..8a091045c58e 100644
--- a/pkgs/tools/system/uefitool/new-engine.nix
+++ b/pkgs/tools/system/uefitool/new-engine.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "uefitool";
-  version = "A76";
+  version = "A77";
 
   src = fetchFromGitHub {
     owner = "LongSoft";
     repo = "uefitool";
     tag = finalAttrs.version;
-    hash = "sha256-EW2beeuwhMAplI9eBsa+MGTUJTybocxuDaTLrfb8SCU=";
+    hash = "sha256-7Kax+W+6DrmmXH9yDT3m+9FAocmwHAHWRUNo/rr2lp4=";
   };
 
   buildInputs = [ qt6.qtbase ];
