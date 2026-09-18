From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.myhdl: 0.11.51 -> 0.11.52
Date: Fri, 18 Sep 2026 13:01:42 +0000
Message-ID: <564585.patch.fe68bb12bceb@nixpkgs.nixlore.dev>
In-Reply-To: <564585@nixpkgs.nixlore.dev>
References: <564585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564585/commits/fe68bb12bceb036f9432c0177b630f912814dc14
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/myhdl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/myhdl/default.nix b/pkgs/development/python-modules/myhdl/default.nix
index 22cc2af4893b..3a2660fe091e 100644
--- a/pkgs/development/python-modules/myhdl/default.nix
+++ b/pkgs/development/python-modules/myhdl/default.nix
@@ -14,13 +14,13 @@
 
 buildPythonPackage rec {
   pname = "myhdl";
-  version = "0.11.51";
+  version = "0.11.52";
   pyproject = true;
 
   # No recent tags on GitHub
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-nZEdYLRjk2rgS3byc4iu9oJazodnoNg63MBUMasGZiw=";
+    hash = "sha256-gUz3hyyBan+4q+ltmLJDuBXanomAVt/bvbaAY9ruZJY=";
   };
 
   build-system = [
