From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.signxml: 5.3.0 -> 5.3.1
Date: Wed, 25 Nov 2026 18:16:46 +0000
Message-ID: <593206.patch.c36c78ff1751@nixpkgs.nixlore.dev>
In-Reply-To: <593206@nixpkgs.nixlore.dev>
References: <593206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593206/commits/c36c78ff175142b648238488d12dcfe096c5a263
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/signxml/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/signxml/default.nix b/pkgs/development/python-modules/signxml/default.nix
index 856c6211e2bb..27c6b260dd14 100644
--- a/pkgs/development/python-modules/signxml/default.nix
+++ b/pkgs/development/python-modules/signxml/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "signxml";
-  version = "5.3.0";
+  version = "5.3.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "XML-Security";
     repo = "signxml";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-PU4VISGt2gEJ1NOYQjbrn6fZQIc4mARPr4LhpwQxQRs=";
+    hash = "sha256-vFfb1ugFKZDd7gSScXo+bzcCvEW3+TI+Ba6ZtjSyuQ4=";
   };
 
   build-system = [
