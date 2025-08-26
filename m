From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.plyer: Adopt by NGI team
Date: Tue, 26 Aug 2025 14:47:48 +0000
Message-ID: <437133.patch.50d67d0284b1@nixpkgs.nixlore.dev>
In-Reply-To: <437133@nixpkgs.nixlore.dev>
References: <437133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437133/commits/50d67d0284b13638828d1c24595fbbcd1773ff28
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current maintainer said that they have no reason to maintain this anymore.
---
 pkgs/development/python-modules/plyer/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/plyer/default.nix b/pkgs/development/python-modules/plyer/default.nix
index 0bd4106b6c66..39d482712bdb 100644
--- a/pkgs/development/python-modules/plyer/default.nix
+++ b/pkgs/development/python-modules/plyer/default.nix
@@ -81,6 +81,8 @@ buildPythonPackage rec {
     description = "Plyer is a platform-independent api to use features commonly found on various platforms";
     homepage = "https://github.com/kivy/plyer";
     license = licenses.mit;
-    maintainers = with maintainers; [ rski ];
+    teams = [
+      lib.teams.ngi
+    ];
   };
 }
