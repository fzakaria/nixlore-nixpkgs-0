From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.flexit-bacnet: 2.2.3 -> 2.3.2
Date: Fri, 06 Nov 2026 10:48:58 +0000
Message-ID: <583969.patch.ec37573402a2@nixpkgs.nixlore.dev>
In-Reply-To: <583969@nixpkgs.nixlore.dev>
References: <583969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583969/commits/ec37573402a20a691f5d31655ec6b0112c43967b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flexit-bacnet/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/flexit-bacnet/default.nix b/pkgs/development/python-modules/flexit-bacnet/default.nix
index 67dfe86ff378..2f7356cfe803 100644
--- a/pkgs/development/python-modules/flexit-bacnet/default.nix
+++ b/pkgs/development/python-modules/flexit-bacnet/default.nix
@@ -7,14 +7,14 @@
 
 buildPythonPackage rec {
   pname = "flexit-bacnet";
-  version = "2.2.3";
+  version = "2.3.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "piotrbulinski";
     repo = "flexit_bacnet";
     tag = version;
-    hash = "sha256-MudBn+ki/jqeFK1iz/vAXaXkkddLThO+1T4BXFJ90lk=";
+    hash = "sha256-qocnjn0l3E0v+/kv29BaVsc1IydH50WpRurgQK5bL6E=";
   };
 
   build-system = [ setuptools ];
