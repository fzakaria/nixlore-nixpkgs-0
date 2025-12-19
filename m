From: "Andreas Wiese" <aw-devel@meterriblecrew.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ham: 2025-02-25 -> 2025-11-12
Date: Fri, 19 Dec 2025 01:08:14 +0000
Message-ID: <472237.patch.92bcddae2c18@nixpkgs.nixlore.dev>
In-Reply-To: <472237@nixpkgs.nixlore.dev>
References: <472237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472237/commits/92bcddae2c1843b62b6ae8c67a04a225d8e71a2e
X-GitHub-Login: herrwiese
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/ham/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ha/ham/package.nix b/pkgs/by-name/ha/ham/package.nix
index 014ed638399a..9b05e092975a 100644
--- a/pkgs/by-name/ha/ham/package.nix
+++ b/pkgs/by-name/ha/ham/package.nix
@@ -8,13 +8,13 @@
 
 perlPackages.buildPerlPackage {
   pname = "ham-unstable";
-  version = "2025-02-25";
+  version = "2025-11-12";
 
   src = fetchFromGitHub {
     owner = "kernkonzept";
     repo = "ham";
-    rev = "81b6f05fd91865c7d42b94a683388504489356dc";
-    hash = "sha256-a1JaUD/jrF7Yf+vyUoKQFjojxenmsCVw3Uo8u7RjPiQ=";
+    rev = "11c8b146f8b11e7f284050fe205ae8afb1715541";
+    hash = "sha256-SlraTVE03UEF5Spjy6ZEPbhS/INBR/9MaRLw4/AxZds=";
   };
 
   outputs = [ "out" ];
