From: "Neil Mayhew" <nix@neil.mayhew.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] symbola: fix disappearing source (#425659)
Date: Fri, 08 Aug 2025 11:10:42 +0000
Message-ID: <431982.patch.06ece53bbdb6@nixpkgs.nixlore.dev>
In-Reply-To: <431982@nixpkgs.nixlore.dev>
References: <431982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431982/commits/06ece53bbdb65930ed1bb89f0a2cfc002345ac59
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit bd76863061fe34179f2ee2257db35bb74c0d9261)
---
 pkgs/data/fonts/gdouros/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/data/fonts/gdouros/default.nix b/pkgs/data/fonts/gdouros/default.nix
index 9e47b342c86b..d6244752efec 100644
--- a/pkgs/data/fonts/gdouros/default.nix
+++ b/pkgs/data/fonts/gdouros/default.nix
@@ -74,7 +74,7 @@ let
       inherit pname version;
 
       src = fetchzip {
-        url = "https://web.archive.org/web/20240212172059/https://dn-works.com/wp-content/uploads/2020/UFAS-Fonts/${file}";
+        url = "https://web.archive.org/web/20221006174450/https://dn-works.com/wp-content/uploads/2020/UFAS-Fonts/${file}";
         stripRoot = false;
         inherit hash;
       };
@@ -91,12 +91,12 @@ let
 
       meta = {
         inherit description;
-        # see https://web.archive.org/web/20240212172059/https://dn-works.com/wp-content/uploads/2020/UFAS-Docs/License.pdf
+        # see https://web.archive.org/web/20221006174450/https://dn-works.com/wp-content/uploads/2020/UFAS-Docs/License.pdf
         # quite draconian: non-commercial, no modifications,
         # no redistribution, "a single instantiation and no
         # network installation"
         license = lib.licenses.unfree;
-        homepage = "https://web.archive.org/web/20240212172059/https://dn-works.com/ufas/";
+        homepage = "https://web.archive.org/web/20221006174450/https://dn-works.com/ufas/";
       };
     };
 in
