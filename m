From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.openhomedevice: 2.3.1 -> 2.6
Date: Fri, 11 Sep 2026 06:40:12 +0000
Message-ID: <562170.patch.610d7de9a483@nixpkgs.nixlore.dev>
In-Reply-To: <562170@nixpkgs.nixlore.dev>
References: <562170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562170/commits/610d7de9a483163e9b275ae30f2ec629ff39e211
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/openhomedevice/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/openhomedevice/default.nix b/pkgs/development/python-modules/openhomedevice/default.nix
index cd7cd11f7843..834fdac2239c 100644
--- a/pkgs/development/python-modules/openhomedevice/default.nix
+++ b/pkgs/development/python-modules/openhomedevice/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "openhomedevice";
-  version = "2.3.1";
+  version = "2.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bazwilliams";
     repo = "openhomedevice";
     tag = version;
-    hash = "sha256-u05aciRFCnqMJRClUMApAPDLpXOKn4wUTLgvR7BVZTA=";
+    hash = "sha256-vAOPsoZoDrsl2KQeZHlh0UC1ay3nnkdfk05xMkpsp3A=";
   };
 
   build-system = [ setuptools ];
