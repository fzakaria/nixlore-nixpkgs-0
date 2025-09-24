From: "Augustin Trancart" <augustin.trancart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.osmnx: adopt it by the geospatial team
Date: Wed, 24 Sep 2025 08:44:02 +0000
Message-ID: <445744.patch.c193701c7781@nixpkgs.nixlore.dev>
In-Reply-To: <445744@nixpkgs.nixlore.dev>
References: <445744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445744/commits/c193701c77817fb10281b81b1651a0c9d4c40ea2
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/osmnx/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/osmnx/default.nix b/pkgs/development/python-modules/osmnx/default.nix
index bcca8914ca2d..da769d05c227 100644
--- a/pkgs/development/python-modules/osmnx/default.nix
+++ b/pkgs/development/python-modules/osmnx/default.nix
@@ -62,5 +62,6 @@ buildPythonPackage rec {
     changelog = "https://github.com/gboeing/osmnx/blob/${src.rev}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ psyanticy ];
+    teams = [ lib.teams.geospatial ];
   };
 }
