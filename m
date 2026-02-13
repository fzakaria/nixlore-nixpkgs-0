From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ubports-pdk: 0-unstable-2025-10-29 -> 0-unstable-2026-02-10
Date: Fri, 13 Feb 2026 09:13:26 +0000
Message-ID: <490050.patch.47ccddc05c94@nixpkgs.nixlore.dev>
In-Reply-To: <490050@nixpkgs.nixlore.dev>
References: <490050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490050/commits/47ccddc05c9421ae63d5b2fe63de6c90379a7b61
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ub/ubports-pdk/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ub/ubports-pdk/package.nix b/pkgs/by-name/ub/ubports-pdk/package.nix
index 838d63264de8..ec84c9fa2323 100644
--- a/pkgs/by-name/ub/ubports-pdk/package.nix
+++ b/pkgs/by-name/ub/ubports-pdk/package.nix
@@ -15,13 +15,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "ubports-pdk";
-  version = "0-unstable-2025-10-29";
+  version = "0-unstable-2026-02-10";
 
   src = fetchFromGitHub {
     owner = "ubports";
     repo = "ubports-pdk";
-    rev = "10d9e3c09fedefd990c13f7202accef30e59e7ab";
-    hash = "sha256-Vb82029iDzHKLgAjUINJHYZRzTWKoJ5+XhcHm4z0k1Y=";
+    rev = "e9b40219d46866faf03cd2a36f8af7a5a38886bc";
+    hash = "sha256-KNzdq3+hsgY2Kufdd5GJ4g1D0xQaqT8/3cS12IDJtMk=";
   };
 
   strictDeps = true;
