From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] epub-thumbnailer: 0-unstable-2024-03-26 -> 0.0.1-unstable-2026-11-10
Date: Fri, 13 Nov 2026 14:18:23 +0000
Message-ID: <587699.patch.d3a58ecaf60b@nixpkgs.nixlore.dev>
In-Reply-To: <587699@nixpkgs.nixlore.dev>
References: <587699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587699/commits/d3a58ecaf60b20eda26e48503f725a7034068e40
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ep/epub-thumbnailer/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ep/epub-thumbnailer/package.nix b/pkgs/by-name/ep/epub-thumbnailer/package.nix
index 5796b8321289..699fac118c51 100644
--- a/pkgs/by-name/ep/epub-thumbnailer/package.nix
+++ b/pkgs/by-name/ep/epub-thumbnailer/package.nix
@@ -7,14 +7,14 @@
 
 python3.pkgs.buildPythonApplication {
   pname = "epub-thumbnailer";
-  version = "0-unstable-2024-03-26";
+  version = "0.0.1-unstable-2026-11-10";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "marianosimone";
     repo = "epub-thumbnailer";
-    rev = "de4b5bf0fcd1817d560f180231f7bd22d330f1be";
-    hash = "sha256-r0t2enybUEminXOHjx6uH6LvQtmzTRPZm/gY3Vi2c64=";
+    rev = "cae24eac78efa9d6777a775701a1e789898901c0";
+    hash = "sha256-n4iKJcuu02FxGw+3DEl4MWIz7RsXYibBV3JH+/T9O60=";
   };
 
   nativeBuildInputs = with python3.pkgs; [
