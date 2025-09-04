From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.defusedcsv: 2.0.0 -> 3.0.0
Date: Thu, 04 Sep 2025 09:40:18 +0000
Message-ID: <440102.patch.68054da0c50b@nixpkgs.nixlore.dev>
In-Reply-To: <440102@nixpkgs.nixlore.dev>
References: <440102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440102/commits/68054da0c50bb17b0f56a1780680e0ad985ddafd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/defusedcsv/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/defusedcsv/default.nix b/pkgs/development/python-modules/defusedcsv/default.nix
index ceebfba65114..5fe4db7e1abe 100644
--- a/pkgs/development/python-modules/defusedcsv/default.nix
+++ b/pkgs/development/python-modules/defusedcsv/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "defusedcsv";
-  version = "2.0.0";
+  version = "3.0.0";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "raphaelm";
     repo = "defusedcsv";
     tag = "v${version}";
-    hash = "sha256-y8qLVfdkxRrDjtrTOLK5Zvi/1Vyv8eOnCueUkaRp4sQ=";
+    hash = "sha256-OEDZbltnh2tAM58Kk852W0so7oOSv7S+S046MjIOMfY=";
   };
 
   pythonImportsCheck = [ "defusedcsv.csv" ];
