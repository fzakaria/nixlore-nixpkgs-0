From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.kanidm: 1.2.0 -> 1.8.5
Date: Sun, 07 Sep 2025 11:16:59 +0000
Message-ID: <440890.patch.ee2208dcd7eb@nixpkgs.nixlore.dev>
In-Reply-To: <440890@nixpkgs.nixlore.dev>
References: <440890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440890/commits/ee2208dcd7eb6ab7570c06fb82bc332f3264fbb4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/kanidm/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/kanidm/default.nix b/pkgs/development/python-modules/kanidm/default.nix
index 39675905e0d1..84fcb17fc1c9 100644
--- a/pkgs/development/python-modules/kanidm/default.nix
+++ b/pkgs/development/python-modules/kanidm/default.nix
@@ -20,7 +20,7 @@
 
 buildPythonPackage rec {
   pname = "kanidm";
-  version = "1.2.0";
+  version = "1.8.5";
   pyproject = true;
 
   src = fetchFromGitHub {
