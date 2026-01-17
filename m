From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.limnoria: 2025.11.2 -> 2026.1.16
Date: Sat, 17 Jan 2026 03:10:23 +0000
Message-ID: <480898.patch.f699d45e70c5@nixpkgs.nixlore.dev>
In-Reply-To: <480898@nixpkgs.nixlore.dev>
References: <480898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480898/commits/f699d45e70c5690cd68d17d6d28e48e2bf71a6b3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/limnoria/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/limnoria/default.nix b/pkgs/development/python-modules/limnoria/default.nix
index 53a35daf5a77..7e32a2dc794a 100644
--- a/pkgs/development/python-modules/limnoria/default.nix
+++ b/pkgs/development/python-modules/limnoria/default.nix
@@ -17,12 +17,12 @@
 
 buildPythonPackage rec {
   pname = "limnoria";
-  version = "2025.11.2";
+  version = "2026.1.16";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-cvlp1cfsdN8lv8hFvaHV6vtWEJ0CJUBmN1yCgxrhMi8=";
+    hash = "sha256-ZkEXZMjJsEgSwX2a8TwaQ/vtvskSOFwNBZg/Ru5q/bc=";
   };
 
   build-system = [ setuptools ];
