From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crossfire-gridarta: use pname instead of name
Date: Mon, 26 Jan 2026 09:53:58 +0000
Message-ID: <483928.patch.949cad61d43d@nixpkgs.nixlore.dev>
In-Reply-To: <483928@nixpkgs.nixlore.dev>
References: <483928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483928/commits/949cad61d43d28f78e1b41e6f553c29307848ad7
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/crossfire-gridarta/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cr/crossfire-gridarta/package.nix b/pkgs/by-name/cr/crossfire-gridarta/package.nix
index a231feee581d..3f4b8ab5d15b 100644
--- a/pkgs/by-name/cr/crossfire-gridarta/package.nix
+++ b/pkgs/by-name/cr/crossfire-gridarta/package.nix
@@ -8,7 +8,7 @@
 }:
 
 stdenv.mkDerivation {
-  name = "crossfire-gridarta";
+  pname = "crossfire-gridarta";
   version = "2025-04";
 
   src = fetchgit {
