From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jwt-cpp: 0.7.2 -> 0.7.3
Date: Tue, 24 Nov 2026 07:52:54 +0000
Message-ID: <592461.patch.3b19add63cb8@nixpkgs.nixlore.dev>
In-Reply-To: <592461@nixpkgs.nixlore.dev>
References: <592461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592461/commits/3b19add63cb8c742a991eb3dab95e2c61bf82b0d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jw/jwt-cpp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/jw/jwt-cpp/package.nix b/pkgs/by-name/jw/jwt-cpp/package.nix
index 0227ee1a422b..1214d56c7ccb 100644
--- a/pkgs/by-name/jw/jwt-cpp/package.nix
+++ b/pkgs/by-name/jw/jwt-cpp/package.nix
@@ -10,7 +10,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "jwt-cpp";
-  version = "0.7.2";
+  version = "0.7.3";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -19,7 +19,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "Thalhammer";
     repo = "jwt-cpp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-jzxK21mc7M6+ozxLo5KCqb7A/6gLWNaim5/UC7kZqHE=";
+    hash = "sha256-mRvtyw32Rv0xrrmX4VaAmyyZ1BDI9aV4O8PefCrbxJk=";
   };
 
   nativeBuildInputs = [ cmake ];
