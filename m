From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dms: 1.7.2 -> 1.8.0
Date: Tue, 28 Jul 2026 06:51:57 +0000
Message-ID: <546566.patch.b11ee82483dc@nixpkgs.nixlore.dev>
In-Reply-To: <546566@nixpkgs.nixlore.dev>
References: <546566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546566/commits/b11ee82483dc9b92d7006dce2579866361bd9abd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dm/dms/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dm/dms/package.nix b/pkgs/by-name/dm/dms/package.nix
index 02e01cef22bc..2f29d6089124 100644
--- a/pkgs/by-name/dm/dms/package.nix
+++ b/pkgs/by-name/dm/dms/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "dms";
-  version = "1.7.2";
+  version = "1.8.0";
 
   src = fetchFromGitHub {
     owner = "anacrolix";
     repo = "dms";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-C1XcaPQp+T0scrCBsvqjJrmUR0N7mJOQC9Z2TxvtYc8=";
+    hash = "sha256-WeilPG0eOarwFxp67/ebvyFu/99DmDoSg6llE/3Fz+0=";
   };
 
-  vendorHash = "sha256-f6Jl78ZPLD7Oq4Bq8MBQpHEKnBvpyTWZ9qHa1fGOlgA=";
+  vendorHash = "sha256-kzdh2xlUQCFA9cCixy8h2WkbhDTW5PHxnAKEJwcgkOE=";
 
   meta = {
     homepage = "https://github.com/anacrolix/dms";
