From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.schwifty: 2025.9.0 -> 2026.1.0
Date: Wed, 28 Jan 2026 19:36:41 +0000
Message-ID: <484830.patch.ed4326364605@nixpkgs.nixlore.dev>
In-Reply-To: <484830@nixpkgs.nixlore.dev>
References: <484830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484830/commits/ed4326364605372568045390ae4d715e46ac1349
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/schwifty/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/schwifty/default.nix b/pkgs/development/python-modules/schwifty/default.nix
index 817227b07921..ba5cb0e4ee65 100644
--- a/pkgs/development/python-modules/schwifty/default.nix
+++ b/pkgs/development/python-modules/schwifty/default.nix
@@ -23,12 +23,12 @@
 
 buildPythonPackage rec {
   pname = "schwifty";
-  version = "2025.9.0";
+  version = "2026.1.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-QoO4pMAtrsgaJ1yUYHc+otG3eMpw67W8sS7B/H3AoJk=";
+    hash = "sha256-VhZBQDAewy23iyMfli9Xsf1zIAKO6Q38OWNEOW9pdJg=";
   };
 
   build-system = [
