From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.cocotb: add maintainer evanwporter
Date: Mon, 26 Oct 2026 11:48:24 +0000
Message-ID: <579191.patch.39ead527821d@nixpkgs.nixlore.dev>
In-Reply-To: <579191@nixpkgs.nixlore.dev>
References: <579191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579191/commits/39ead527821df5a23e104f68d88b23054b933f41
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cocotb/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/cocotb/default.nix b/pkgs/development/python-modules/cocotb/default.nix
index a89501f1b8ff..53bd3d1d5c3c 100644
--- a/pkgs/development/python-modules/cocotb/default.nix
+++ b/pkgs/development/python-modules/cocotb/default.nix
@@ -89,6 +89,7 @@ buildPythonPackage rec {
     maintainers = with lib.maintainers; [
       matthuszagh
       jleightcap
+      evanwporter
     ];
   };
 }
