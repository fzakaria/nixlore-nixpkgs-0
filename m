From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gui-for-clash: 1.18.0 -> 1.19.0
Date: Thu, 22 Jan 2026 16:32:41 +0000
Message-ID: <482742.patch.c1d8504d91bd@nixpkgs.nixlore.dev>
In-Reply-To: <482742@nixpkgs.nixlore.dev>
References: <482742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482742/commits/c1d8504d91bd58a2e733bca773ed0693fdb57d7b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/gui-for-clash/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gu/gui-for-clash/package.nix b/pkgs/by-name/gu/gui-for-clash/package.nix
index dcad0681a444..a77ff5497dac 100644
--- a/pkgs/by-name/gu/gui-for-clash/package.nix
+++ b/pkgs/by-name/gu/gui-for-clash/package.nix
@@ -18,13 +18,13 @@
 
 let
   pname = "gui-for-clash";
-  version = "1.18.0";
+  version = "1.19.0";
 
   src = fetchFromGitHub {
     owner = "GUI-for-Cores";
     repo = "GUI.for.Clash";
     tag = "v${version}";
-    hash = "sha256-M5M3o7RIXszMW2KGv2UDyR002dNOL3FFj0zM4w4D+U0=";
+    hash = "sha256-eLpSpF0Lq4bQoK2K7ttGaIwrkY+WKUSuM5oG9ACMOPU=";
   };
 
   metaCommon = {
