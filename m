From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ubports-pdk: 0-unstable-2026-02-10 -> 0-unstable-2026-02-20
Date: Sat, 21 Feb 2026 03:30:02 +0000
Message-ID: <492658.patch.51d5a4a2ed09@nixpkgs.nixlore.dev>
In-Reply-To: <492658@nixpkgs.nixlore.dev>
References: <492658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492658/commits/51d5a4a2ed0931909c7f653f4b7765a7032afa9d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ub/ubports-pdk/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ub/ubports-pdk/package.nix b/pkgs/by-name/ub/ubports-pdk/package.nix
index ec84c9fa2323..e6e4a19374ac 100644
--- a/pkgs/by-name/ub/ubports-pdk/package.nix
+++ b/pkgs/by-name/ub/ubports-pdk/package.nix
@@ -15,13 +15,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "ubports-pdk";
-  version = "0-unstable-2026-02-10";
+  version = "0-unstable-2026-02-20";
 
   src = fetchFromGitHub {
     owner = "ubports";
     repo = "ubports-pdk";
-    rev = "e9b40219d46866faf03cd2a36f8af7a5a38886bc";
-    hash = "sha256-KNzdq3+hsgY2Kufdd5GJ4g1D0xQaqT8/3cS12IDJtMk=";
+    rev = "b0c0832167a4cd7d9db6fd47475e6c71143a7b89";
+    hash = "sha256-c5+v5RDADJO6gJvzI2j8LXtF1JDEYaLJWYMS/ndcFYo=";
   };
 
   strictDeps = true;
