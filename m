From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grav: 1.7.53.2 -> 2.0.17
Date: Thu, 25 Jun 2026 21:24:27 +0000
Message-ID: <535398.patch.c44860ebbaaf@nixpkgs.nixlore.dev>
In-Reply-To: <535398@nixpkgs.nixlore.dev>
References: <535398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535398/commits/c44860ebbaaf3016f544b2d3edf4990848727246
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grav/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gr/grav/package.nix b/pkgs/by-name/gr/grav/package.nix
index f8e2888e4cc2..cfc4c0b76869 100644
--- a/pkgs/by-name/gr/grav/package.nix
+++ b/pkgs/by-name/gr/grav/package.nix
@@ -6,7 +6,7 @@
 }:
 
 let
-  version = "1.7.53.2";
+  version = "2.0.17";
 in
 stdenvNoCC.mkDerivation {
   pname = "grav";
@@ -14,7 +14,7 @@ stdenvNoCC.mkDerivation {
 
   src = fetchzip {
     url = "https://github.com/getgrav/grav/releases/download/${version}/grav-admin-v${version}.zip";
-    hash = "sha256-6cQotHwIwWFR5phFQI9r79jpd+iYA1HpFBbYIzEVBsc=";
+    hash = "sha256-Z+T9Pl8d2VirYT9g05hmHzNzuxpnb7KTw8ynqJ0NO20=";
   };
 
   patches = [
