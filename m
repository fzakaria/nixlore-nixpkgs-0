From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.hatch-gettext: 1.1.2 -> 1.1.3
Date: Mon, 23 Nov 2026 07:45:11 +0000
Message-ID: <591996.patch.9fd3e9e38114@nixpkgs.nixlore.dev>
In-Reply-To: <591996@nixpkgs.nixlore.dev>
References: <591996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591996/commits/9fd3e9e3811407f3941a796b55b8fea58afe82c8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hatch-gettext/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hatch-gettext/default.nix b/pkgs/development/python-modules/hatch-gettext/default.nix
index 87db6fb6f1cb..c6bcc637ed09 100644
--- a/pkgs/development/python-modules/hatch-gettext/default.nix
+++ b/pkgs/development/python-modules/hatch-gettext/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "hatch-gettext";
-  version = "1.1.2";
+  version = "1.1.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "damonlynch";
     repo = "hatch-gettext";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-EPyG9RYVdxEvgfHLb18zNCe5Wk6he+QAzxVCsNWu56k=";
+    hash = "sha256-IhUvKhIKZQu0n44SIs5RSoZznvFrJJXL7dpxMNINZsA=";
   };
 
   build-system = [
