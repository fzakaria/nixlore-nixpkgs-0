From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mapproxy: 5.0.0 -> 5.1.1
Date: Sun, 05 Oct 2025 12:24:03 +0000
Message-ID: <448832.patch.b7ad7e0c85cb@nixpkgs.nixlore.dev>
In-Reply-To: <448832@nixpkgs.nixlore.dev>
References: <448832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448832/commits/b7ad7e0c85cbb604fd5e7d3c90bbcdb29430648d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mapproxy/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/mapproxy/package.nix b/pkgs/by-name/ma/mapproxy/package.nix
index 9b01f2851989..50f45c37b661 100644
--- a/pkgs/by-name/ma/mapproxy/package.nix
+++ b/pkgs/by-name/ma/mapproxy/package.nix
@@ -7,7 +7,7 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "mapproxy";
-  version = "5.0.0";
+  version = "5.1.1";
   pyproject = true;
   disabled = python3Packages.pythonOlder "3.8";
 
@@ -15,7 +15,7 @@ python3Packages.buildPythonApplication rec {
     owner = "mapproxy";
     repo = "mapproxy";
     tag = version;
-    hash = "sha256-+L9ZTgWh4E5cUGeP0rTclDbnqIzc/DlHvIXR+kDcjm8=";
+    hash = "sha256-4TRaY/NfOjmq5v+6Rv2UGwF1rqnw4UggVOX2HMa5mVI=";
   };
 
   prePatch = ''
