From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.hawkauthlib: 0.1.1 -> 2.0.0
Date: Wed, 27 Aug 2025 06:31:52 +0000
Message-ID: <437413.patch.8c902fa426bc@nixpkgs.nixlore.dev>
In-Reply-To: <437413@nixpkgs.nixlore.dev>
References: <437413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437413/commits/8c902fa426bc81027e2a6f3450ee946faa6eb3d1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hawkauthlib/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hawkauthlib/default.nix b/pkgs/development/python-modules/hawkauthlib/default.nix
index 757ee10a22f5..8c552f909f60 100644
--- a/pkgs/development/python-modules/hawkauthlib/default.nix
+++ b/pkgs/development/python-modules/hawkauthlib/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "hawkauthlib";
-  version = "0.1.1";
+  version = "2.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mozilla-services";
     repo = "hawkauthlib";
     tag = "v${version}";
-    hash = "sha256-UW++gLQX1U4jFwccL+O5wl2r/d2OZ5Ug0wcnSfqtIVc=";
+    hash = "sha256-dFBGrk7vdZMNTuWvXXWXA4iF/vmiUnK9ds8edN2Yt10=";
   };
 
   postPatch = ''
