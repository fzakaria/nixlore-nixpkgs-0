From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sshpubkeys: 3.3.1 -> 3.2.0
Date: Sun, 24 Aug 2025 18:47:56 +0000
Message-ID: <436546.patch.5cf272a33f6d@nixpkgs.nixlore.dev>
In-Reply-To: <436546@nixpkgs.nixlore.dev>
References: <436546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436546/commits/5cf272a33f6d04997a10e3513aab2bbee9530a43
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sshpubkeys/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sshpubkeys/default.nix b/pkgs/development/python-modules/sshpubkeys/default.nix
index 0f2fc24474a1..54e9744f9dc4 100644
--- a/pkgs/development/python-modules/sshpubkeys/default.nix
+++ b/pkgs/development/python-modules/sshpubkeys/default.nix
@@ -7,7 +7,7 @@
 }:
 
 buildPythonPackage rec {
-  version = "3.3.1";
+  version = "3.2.0";
   format = "setuptools";
   pname = "sshpubkeys";
 
@@ -15,7 +15,7 @@ buildPythonPackage rec {
     owner = "ojarva";
     repo = "python-${pname}";
     rev = version;
-    sha256 = "1qsixmqg97kyvg1naw76blq4314vaw4hl5f9wi0v111mcmdia1r4";
+    sha256 = "sha256-WDQX7pIi4sqF/W84IgmIL85cBiT+nX4pSMkJ9lvfQ00=";
   };
 
   propagatedBuildInputs = [
