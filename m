From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytradfri: 14.0.0 -> 15.0.0
Date: Thu, 19 Nov 2026 20:56:33 +0000
Message-ID: <590596.patch.f2ec98052cc8@nixpkgs.nixlore.dev>
In-Reply-To: <590596@nixpkgs.nixlore.dev>
References: <590596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590596/commits/f2ec98052cc82ab2b46aba79a11d86251c18072c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytradfri/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pytradfri/default.nix b/pkgs/development/python-modules/pytradfri/default.nix
index 22c89053bb14..34111c842739 100644
--- a/pkgs/development/python-modules/pytradfri/default.nix
+++ b/pkgs/development/python-modules/pytradfri/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "pytradfri";
-  version = "14.0.0";
+  version = "15.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "home-assistant-libs";
     repo = "pytradfri";
     tag = version;
-    hash = "sha256-oYYi1P0Zu9PLsacUW//BlJlLmeOVvHgb/lR52KwZ7N8=";
+    hash = "sha256-CibNk0cpIGRlIg9O8yLpyTEct1vBHixma/Ty6iA4/Rg=";
   };
 
   build-system = [ setuptools ];
