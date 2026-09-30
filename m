From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.identify: 2.6.19 -> 2.6.20
Date: Wed, 30 Sep 2026 21:17:22 +0000
Message-ID: <568784.patch.dfc5ede1fb99@nixpkgs.nixlore.dev>
In-Reply-To: <568784@nixpkgs.nixlore.dev>
References: <568784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568784/commits/dfc5ede1fb99175fa38e764b7174c4e6436d441d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/identify/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/identify/default.nix b/pkgs/development/python-modules/identify/default.nix
index 9395ca37f998..5b6b7f15d936 100644
--- a/pkgs/development/python-modules/identify/default.nix
+++ b/pkgs/development/python-modules/identify/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "identify";
-  version = "2.6.19";
+  version = "2.6.20";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pre-commit";
     repo = "identify";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-YaPVRyJ0mKvtHPxLJZVVWlBkp4jXbjt21c3yNtn11p8=";
+    hash = "sha256-DWaCz1Veyg7SJLY1JbiGKz0QpxmYUtK1ru6aFdFfwbY=";
   };
 
   build-system = [ setuptools ];
