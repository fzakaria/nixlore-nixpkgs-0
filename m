From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-duco-connectivity: 0.12.0 -> 0.18.0
Date: Wed, 09 Sep 2026 18:38:26 +0000
Message-ID: <561694.patch.33ce648a6bcb@nixpkgs.nixlore.dev>
In-Reply-To: <561694@nixpkgs.nixlore.dev>
References: <561694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561694/commits/33ce648a6bcbfeb7490552cfd9467691e9ace5f6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-duco-connectivity/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-duco-connectivity/default.nix b/pkgs/development/python-modules/python-duco-connectivity/default.nix
index eb83a7098283..4698f0b4ee4b 100644
--- a/pkgs/development/python-modules/python-duco-connectivity/default.nix
+++ b/pkgs/development/python-modules/python-duco-connectivity/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "python-duco-connectivity";
-  version = "0.12.0";
+  version = "0.18.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ronaldvdmeer";
     repo = "python-duco-connectivity";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-eBjHvZ9jO2na+DcmttWWAPkAltYp+8ZacMkZZc2xQjU=";
+    hash = "sha256-Q/91AfxLzdS6yOyOOPOUFkHAnF6Y/CAijRACsY5jDRs=";
   };
 
   build-system = [ setuptools ];
