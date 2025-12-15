From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.london-tube-status: 0.6.1 -> 0.7
Date: Mon, 15 Dec 2025 23:15:55 +0000
Message-ID: <471181.patch.9424d4854278@nixpkgs.nixlore.dev>
In-Reply-To: <471181@nixpkgs.nixlore.dev>
References: <471181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471181/commits/9424d48542785c38fb03b37d42c25218799d5211
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/london-tube-status/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/london-tube-status/default.nix b/pkgs/development/python-modules/london-tube-status/default.nix
index 9815ff0ede92..9f47872987fd 100644
--- a/pkgs/development/python-modules/london-tube-status/default.nix
+++ b/pkgs/development/python-modules/london-tube-status/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "london-tube-status";
-  version = "0.6.1";
+  version = "0.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "robmarkcole";
     repo = "London-tube-status";
     tag = version;
-    hash = "sha256-bdkGDVWcyJXH21qGrdJnSa4IW2kJskFTJ5ye6M6eOz4=";
+    hash = "sha256-0uDCrF3abx94X47LQxgALirSF/spJPVD91G2WqXaDVs=";
   };
 
   build-system = [
