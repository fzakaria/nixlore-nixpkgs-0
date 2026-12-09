From: "PhiliPdB" <phlpdbrn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rapidraw: 1.7.2 -> 1.7.3
Date: Wed, 09 Dec 2026 21:51:06 +0000
Message-ID: <600037.patch.b41bdd89aac3@nixpkgs.nixlore.dev>
In-Reply-To: <600037@nixpkgs.nixlore.dev>
References: <600037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600037/commits/b41bdd89aac38d68b7b57d512fcc72bbcd674607
X-GitHub-Login: PhiliPdB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/CyberTimon/RapidRAW/releases/tag/v1.7.3
---
 pkgs/by-name/ra/rapidraw/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ra/rapidraw/package.nix b/pkgs/by-name/ra/rapidraw/package.nix
index 44bc452cda76..3860864129e5 100644
--- a/pkgs/by-name/ra/rapidraw/package.nix
+++ b/pkgs/by-name/ra/rapidraw/package.nix
@@ -61,13 +61,13 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rapidraw";
-  version = "1.7.2";
+  version = "1.7.3";
 
   src = fetchFromGitHub {
     owner = "CyberTimon";
     repo = "RapidRAW";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-mKxYpq8Z+DFyLt8TQtyRhJScDZgRxoUZBSELYaoXHSg=";
+    hash = "sha256-pbnXF6aCZlHL1EG7OtHMxA2uu7lD3t9Xe/meaBU/9B4=";
   };
 
   cargoHash = "sha256-JRq7IdNsrL+vpVP23Q/ONDFgBVm4T+79+DbW/OaVYB8=";
