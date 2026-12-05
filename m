From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.staticmap3: 0.2.0 -> 0.2.1
Date: Sat, 05 Dec 2026 17:03:54 +0000
Message-ID: <598025.patch.606dd4bbe532@nixpkgs.nixlore.dev>
In-Reply-To: <598025@nixpkgs.nixlore.dev>
References: <598025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598025/commits/606dd4bbe5327dd4bf79db3b1e04b5df8f3beaae
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/staticmap3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/staticmap3/default.nix b/pkgs/development/python-modules/staticmap3/default.nix
index c4c95410b391..15937404f425 100644
--- a/pkgs/development/python-modules/staticmap3/default.nix
+++ b/pkgs/development/python-modules/staticmap3/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage rec {
   pname = "staticmap3";
-  version = "0.2.0";
+  version = "0.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "SamR1";
     repo = "staticmap";
     tag = "v${version}";
-    hash = "sha256-SV9D8wYph82IaITXxraC+8YO+taeEc6g/CPjFITzV5Q=";
+    hash = "sha256-IXEbBg0hj0obPdbsIaUGr9OUeoqXptTufBHPs4xDZR0=";
   };
 
   build-system = [
