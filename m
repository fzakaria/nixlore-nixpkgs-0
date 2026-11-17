From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 055/100] python3Packages.pytest-localserver: 0.10.0 -> 0.10.0.post0
Date: Tue, 17 Nov 2026 09:42:54 +0000
Message-ID: <589427.patch.62f1f245225e@nixpkgs.nixlore.dev>
In-Reply-To: <589427@nixpkgs.nixlore.dev>
References: <589427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589427/commits/62f1f245225e6f9860fd049c8392cb76992afa63
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pytest-dev/pytest-localserver/blob/v0.10.0.post0/CHANGES
---
 .../development/python-modules/pytest-localserver/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-localserver/default.nix b/pkgs/development/python-modules/pytest-localserver/default.nix
index f00b6a996d55..6aff7033eab7 100644
--- a/pkgs/development/python-modules/pytest-localserver/default.nix
+++ b/pkgs/development/python-modules/pytest-localserver/default.nix
@@ -9,13 +9,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pytest-localserver";
-  version = "0.10.0";
+  version = "0.10.0.post0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "pytest_localserver";
     inherit (finalAttrs) version;
-    hash = "sha256-JgcZfzkJEqslUl0SmsQ8PIdQSSVzaLP+CbXNA9zFJq8=";
+    hash = "sha256-BsIaZmCdhitCvZy4FjNIIOaW6o93ys3f4VkSfUhkmFE=";
   };
 
   build-system = [ setuptools-scm ];
