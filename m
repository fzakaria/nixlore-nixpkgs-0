From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-yate: 0.4.1 -> 0.5.0
Date: Sun, 14 Dec 2025 21:54:25 +0000
Message-ID: <470852.patch.866a9b707e04@nixpkgs.nixlore.dev>
In-Reply-To: <470852@nixpkgs.nixlore.dev>
References: <470852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470852/commits/866a9b707e046f8a9b2b298ce2aede87e28538de
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-yate/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-yate/default.nix b/pkgs/development/python-modules/python-yate/default.nix
index c7d73bb9eeb8..193e09a5f570 100644
--- a/pkgs/development/python-modules/python-yate/default.nix
+++ b/pkgs/development/python-modules/python-yate/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "python-yate";
-  version = "0.4.1";
+  version = "0.5.0";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "eventphone";
     repo = "python-yate";
     tag = "v${version}";
-    hash = "sha256-AdnlNsEOFuzuGTBmfV9zKyv2iFHEJ4eLMrC6SHHf7m0=";
+    hash = "sha256-/tlDme4RmO9XH5PNTvK2yVzbF+iDNeCY21nArq6NU+g=";
   };
 
   propagatedBuildInputs = [
