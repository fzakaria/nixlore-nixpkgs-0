From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aioice: 0.10.1 -> 0.10.2
Date: Sun, 30 Nov 2025 03:35:07 +0000
Message-ID: <466472.patch.f46b9e62134c@nixpkgs.nixlore.dev>
In-Reply-To: <466472@nixpkgs.nixlore.dev>
References: <466472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466472/commits/f46b9e62134c634afa46252d88ab908f483ee091
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aioice/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioice/default.nix b/pkgs/development/python-modules/aioice/default.nix
index da27c4b35d3d..b9a60e331219 100644
--- a/pkgs/development/python-modules/aioice/default.nix
+++ b/pkgs/development/python-modules/aioice/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "aioice";
-  version = "0.10.1";
+  version = "0.10.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "aiortc";
     repo = "aioice";
     tag = version;
-    hash = "sha256-KFYPzGPm+d1QrFAW9OhTDxroV/MnFusmfy5qcYCfDiM=";
+    hash = "sha256-UEXkTxcpe6mlA2FmMSfDmtcEYE9zwuitpi2Eh188xZc=";
   };
 
   build-system = [
