From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyclipper: 1.3.0.post6 -> 1.4.0
Date: Sat, 10 Jan 2026 03:15:07 +0000
Message-ID: <478617.patch.e5ac895618d9@nixpkgs.nixlore.dev>
In-Reply-To: <478617@nixpkgs.nixlore.dev>
References: <478617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478617/commits/e5ac895618d9fda2a07d489849e39abf09cf7f97
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyclipper/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyclipper/default.nix b/pkgs/development/python-modules/pyclipper/default.nix
index b176c18fe967..7d6e86413052 100644
--- a/pkgs/development/python-modules/pyclipper/default.nix
+++ b/pkgs/development/python-modules/pyclipper/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "pyclipper";
-  version = "1.3.0.post6";
+  version = "1.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fonttools";
     repo = "pyclipper";
     tag = version;
-    hash = "sha256-s2D0ipDatAaF7A1RYOKyI31nkfc/WL3vHWsAMbo+WcY=";
+    hash = "sha256-mh+F3iFCItmLbV6bF7Mi5IaWwjcKrE9Nk6lxglyFUg4=";
   };
 
   build-system = [
