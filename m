From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.dpcontracts: fix version
Date: Thu, 25 Jun 2026 12:34:46 +0000
Message-ID: <535264.patch.e73b7d657ebd@nixpkgs.nixlore.dev>
In-Reply-To: <535264@nixpkgs.nixlore.dev>
References: <535264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535264/commits/e73b7d657ebdcc531ccbe11366462889cc673939
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dpcontracts/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/dpcontracts/default.nix b/pkgs/development/python-modules/dpcontracts/default.nix
index 6844f28ebf13..15bf0d2fee3f 100644
--- a/pkgs/development/python-modules/dpcontracts/default.nix
+++ b/pkgs/development/python-modules/dpcontracts/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage {
   pname = "dpcontracts";
-  version = "unstable-2018-11-20";
+  version = "0.6.0-unstable-2018-11-20";
   pyproject = true;
 
   __structuredAttrs = true;
