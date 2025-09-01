From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.jproperties: 2.1.1 -> 2.1.2
Date: Mon, 01 Sep 2025 14:31:12 +0000
Message-ID: <439214.patch.5f2935603842@nixpkgs.nixlore.dev>
In-Reply-To: <439214@nixpkgs.nixlore.dev>
References: <439214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439214/commits/5f29356038421e52d52bdf3e76b880dc10ba758a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jproperties/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/jproperties/default.nix b/pkgs/development/python-modules/jproperties/default.nix
index f629bdeaf4ba..6f8512b92d04 100644
--- a/pkgs/development/python-modules/jproperties/default.nix
+++ b/pkgs/development/python-modules/jproperties/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "jproperties";
-  version = "2.1.1";
+  version = "2.1.2";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "Tblue";
     repo = "python-jproperties";
     rev = "v${version}";
-    hash = "sha256-O+ALeGHMNjW1dc9IRyLzO81k8DW2vbGjuZqXxgrhYjo=";
+    hash = "sha256-wnhEcPWAFUXR741/LZT3TXqxrU70JZe+90AkVEA3A+k=";
   };
 
   nativeBuildInputs = [ setuptools-scm ];
