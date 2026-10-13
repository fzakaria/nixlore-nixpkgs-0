From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.flit-gettext: 1.0.2 -> 1.1.0
Date: Tue, 13 Oct 2026 16:55:28 +0000
Message-ID: <573667.patch.cddac5f1110b@nixpkgs.nixlore.dev>
In-Reply-To: <573667@nixpkgs.nixlore.dev>
References: <573667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573667/commits/cddac5f1110b1edc007340f878b0393a203db6f8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flit-gettext/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/flit-gettext/default.nix b/pkgs/development/python-modules/flit-gettext/default.nix
index f3d7d110623e..255e49f94976 100644
--- a/pkgs/development/python-modules/flit-gettext/default.nix
+++ b/pkgs/development/python-modules/flit-gettext/default.nix
@@ -20,14 +20,14 @@
 
 buildPythonPackage rec {
   pname = "flit-gettext";
-  version = "1.0.2";
+  version = "1.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "codingjoe";
     repo = "flit-gettext";
     rev = version;
-    hash = "sha256-rCIMwAiXXCJ+PH26/hoPWsuKd68crWStBErAOh9wzUg=";
+    hash = "sha256-jm7EQDoI+v4u/MiBk+yaVFF1f3yMFUsdOPA3tFghLwM=";
   };
 
   patches = [
