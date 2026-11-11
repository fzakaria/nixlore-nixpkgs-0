From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mailsuite: 2.3.4 -> 2.3.7
Date: Wed, 11 Nov 2026 12:13:00 +0000
Message-ID: <586691.patch.9d4a66f1ece5@nixpkgs.nixlore.dev>
In-Reply-To: <586691@nixpkgs.nixlore.dev>
References: <586691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586691/commits/9d4a66f1ece5ce666ce7ffa9d3ff19137355c5be
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mailsuite/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mailsuite/default.nix b/pkgs/development/python-modules/mailsuite/default.nix
index 551dc52b6dbc..57e55a96cb1c 100644
--- a/pkgs/development/python-modules/mailsuite/default.nix
+++ b/pkgs/development/python-modules/mailsuite/default.nix
@@ -22,14 +22,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "mailsuite";
-  version = "2.3.4";
+  version = "2.3.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "seanthegeek";
     repo = "mailsuite";
     tag = finalAttrs.version;
-    hash = "sha256-qjpDBMZY0VJGUHTwfbn6MMZ5q82njHBqza2OkEEoDdY=";
+    hash = "sha256-ooGR5Y+g58sX3CRS53FJ75CvJEDcCbxLhJ0tWV4ACYk=";
   };
 
   build-system = [ hatchling ];
