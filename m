From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.total-connect-client: 2025.12.2 -> 2026.7
Date: Tue, 28 Jul 2026 17:41:21 +0000
Message-ID: <546770.patch.c8eb026729de@nixpkgs.nixlore.dev>
In-Reply-To: <546770@nixpkgs.nixlore.dev>
References: <546770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546770/commits/c8eb026729de0dc5172d43235febff9d1f23fde7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/total-connect-client/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/total-connect-client/default.nix b/pkgs/development/python-modules/total-connect-client/default.nix
index 6c5a65f96ced..f188f8725828 100644
--- a/pkgs/development/python-modules/total-connect-client/default.nix
+++ b/pkgs/development/python-modules/total-connect-client/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "total-connect-client";
-  version = "2025.12.2";
+  version = "2026.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "craigjmidwinter";
     repo = "total-connect-client";
     tag = version;
-    hash = "sha256-ofbGW5OCKAFW+BXYvegHmFrnJKmRx/Ez86Na00bp9cw=";
+    hash = "sha256-kFVjlDgWeepUcMg+GQq5BlBGOXhOPOnRUT8CArlTFV0=";
   };
 
   build-system = [ setuptools ];
