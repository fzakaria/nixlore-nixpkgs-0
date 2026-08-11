From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.osc: 1.27.2 -> 1.28.0
Date: Tue, 11 Aug 2026 11:04:10 +0000
Message-ID: <551439.patch.e06bc0200cdf@nixpkgs.nixlore.dev>
In-Reply-To: <551439@nixpkgs.nixlore.dev>
References: <551439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551439/commits/e06bc0200cdf296dac4056211d8ba7681e91ff22
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/osc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/osc/default.nix b/pkgs/development/python-modules/osc/default.nix
index 53c7fd51c157..03e86ef885f7 100644
--- a/pkgs/development/python-modules/osc/default.nix
+++ b/pkgs/development/python-modules/osc/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "osc";
-  version = "1.27.2";
+  version = "1.28.0";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "openSUSE";
     repo = "osc";
     rev = version;
-    hash = "sha256-PwOJpjlIqOtLw79DK0KWb8ktAQ9vQVnSdf657jPVfLQ=";
+    hash = "sha256-Ti+645MnUlfdBLNlwNzADkZKIgo25GaHfcK7oxN2z9w=";
   };
 
   buildInputs = [ bashInteractive ]; # needed for bash-completion helper
