From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tabcmd: 2.0.18 -> 2.0.20
Date: Wed, 22 Apr 2026 10:08:36 +0000
Message-ID: <512325.patch.963e82a32ea0@nixpkgs.nixlore.dev>
In-Reply-To: <512325@nixpkgs.nixlore.dev>
References: <512325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512325/commits/963e82a32ea0a82ef19143d2b069ab0a565d3757
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tabcmd/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tabcmd/default.nix b/pkgs/development/python-modules/tabcmd/default.nix
index b2282677ee3b..c07319fbe6c8 100644
--- a/pkgs/development/python-modules/tabcmd/default.nix
+++ b/pkgs/development/python-modules/tabcmd/default.nix
@@ -22,14 +22,14 @@
 
 buildPythonPackage rec {
   pname = "tabcmd";
-  version = "2.0.18";
+  version = "2.0.20";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tableau";
     repo = "tabcmd";
     tag = "v${version}";
-    hash = "sha256-Eb9ZboYdco6opKW3Tz0+U9VREWdEyt2xuG62n9WIXPk=";
+    hash = "sha256-BviaCIav8rz37ac126KS4p54gbxzd6vs1p5kTy42bv4=";
   };
 
   prePatch = ''
