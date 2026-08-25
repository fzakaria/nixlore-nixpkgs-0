From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pkg-about: 2.4.3 -> 2.4.4
Date: Tue, 25 Aug 2026 23:09:48 +0000
Message-ID: <556561.patch.c8c5f397806b@nixpkgs.nixlore.dev>
In-Reply-To: <556561@nixpkgs.nixlore.dev>
References: <556561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556561/commits/c8c5f397806b8c6f91509418b635003bf98ac1b5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pkg-about/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pkg-about/default.nix b/pkgs/development/python-modules/pkg-about/default.nix
index fb467c644f83..f25a0fb45ec7 100644
--- a/pkgs/development/python-modules/pkg-about/default.nix
+++ b/pkgs/development/python-modules/pkg-about/default.nix
@@ -13,13 +13,13 @@
 
 buildPythonPackage rec {
   pname = "pkg-about";
-  version = "2.4.3";
+  version = "2.4.4";
   pyproject = true;
 
   src = fetchPypi {
     pname = "pkg_about";
     inherit version;
-    hash = "sha256-CqO4k49pEhjYKPtKC088wdT77WjEc8QH23uKBtfBR0g=";
+    hash = "sha256-tURSRw79LnIOWij+JzDLLjKNPts9gcXdN4tQ9u/gbuQ=";
   };
 
   # Unnecessarily requires the newest versions available for these
