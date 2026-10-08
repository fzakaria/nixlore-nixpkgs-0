From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.victron-ble-ha-parser: 0.7.0 -> 0.8.0
Date: Thu, 08 Oct 2026 19:49:34 +0000
Message-ID: <571845.patch.efe7bfc98c02@nixpkgs.nixlore.dev>
In-Reply-To: <571845@nixpkgs.nixlore.dev>
References: <571845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571845/commits/efe7bfc98c022aa60dc46258b581182b97bef0f8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/victron-ble-ha-parser/default.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/victron-ble-ha-parser/default.nix b/pkgs/development/python-modules/victron-ble-ha-parser/default.nix
index 017eba061d57..0e5b536ea945 100644
--- a/pkgs/development/python-modules/victron-ble-ha-parser/default.nix
+++ b/pkgs/development/python-modules/victron-ble-ha-parser/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "victron-ble-ha-parser";
-  version = "0.7.0";
+  version = "0.8.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rajlaud";
     repo = "victron-ble-ha-parser";
     tag = "v${version}";
-    hash = "sha256-WbJ0OQHTWigszOQ03427Nk6xfKqTHcPQ63tcSvG3x/k=";
+    hash = "sha256-aJvypVg6jHvv1U+soes92uFv5iVDPM13IlaGbUg3Fso=";
   };
 
   build-system = [ setuptools ];
