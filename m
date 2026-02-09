From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.smbprotocol: 1.15.0 -> 1.16.0
Date: Mon, 09 Feb 2026 03:18:58 +0000
Message-ID: <488576.patch.a423581b35a0@nixpkgs.nixlore.dev>
In-Reply-To: <488576@nixpkgs.nixlore.dev>
References: <488576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488576/commits/a423581b35a04003036ce21db62c4c1240356bf2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/smbprotocol/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/smbprotocol/default.nix b/pkgs/development/python-modules/smbprotocol/default.nix
index 264182010e2d..52a9c6c6ad5b 100644
--- a/pkgs/development/python-modules/smbprotocol/default.nix
+++ b/pkgs/development/python-modules/smbprotocol/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "smbprotocol";
-  version = "1.15.0";
+  version = "1.16.0";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "jborean93";
     repo = "smbprotocol";
     tag = "v${version}";
-    hash = "sha256-4BIrJAYazU4Bm6V1bYW/Bw2MXpR7CQpGQ6JammJ75HI=";
+    hash = "sha256-OZedYBOMBO/EegSvg7aq5lIOWdxSOHh+yHDFZ7bwLec=";
   };
 
   propagatedBuildInputs = [
