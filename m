From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.icontract: 2.7.2 -> 2.7.3
Date: Tue, 03 Feb 2026 05:36:49 +0000
Message-ID: <486476.patch.3181d8782983@nixpkgs.nixlore.dev>
In-Reply-To: <486476@nixpkgs.nixlore.dev>
References: <486476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486476/commits/3181d878298314ea3cd9d4c0bcfb1bf88d18676c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/icontract/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/icontract/default.nix b/pkgs/development/python-modules/icontract/default.nix
index 4d5e681e21aa..ef21222ffe55 100644
--- a/pkgs/development/python-modules/icontract/default.nix
+++ b/pkgs/development/python-modules/icontract/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage rec {
   pname = "icontract";
-  version = "2.7.2";
+  version = "2.7.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Parquery";
     repo = "icontract";
     tag = "v${version}";
-    hash = "sha256-FRfDcjylYGWwYPgCipzS+NZYCSPATlQdWtavTo/NZY0=";
+    hash = "sha256-UYBskomnu53A9VCY7y7zAOQm40Y+INOqPK6IqZsk6h0=";
   };
 
   preCheck = ''
