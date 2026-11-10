From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aioice: 0.10.2 -> 0.15.1
Date: Tue, 10 Nov 2026 14:31:26 +0000
Message-ID: <586152.patch.60eaab10399f@nixpkgs.nixlore.dev>
In-Reply-To: <586152@nixpkgs.nixlore.dev>
References: <586152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586152/commits/60eaab10399f35d726ebbbb1bf8eb29e1ee30555
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aioice/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioice/default.nix b/pkgs/development/python-modules/aioice/default.nix
index b9a60e331219..a1e00a723fbf 100644
--- a/pkgs/development/python-modules/aioice/default.nix
+++ b/pkgs/development/python-modules/aioice/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "aioice";
-  version = "0.10.2";
+  version = "0.15.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "aiortc";
     repo = "aioice";
     tag = version;
-    hash = "sha256-UEXkTxcpe6mlA2FmMSfDmtcEYE9zwuitpi2Eh188xZc=";
+    hash = "sha256-HDWcCzetcHioIVf7clc+i5lqvnkhAuK+Ql67ZwWPVBI=";
   };
 
   build-system = [
