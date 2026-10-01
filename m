From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dash-bootstrap-templates: 2.1.0 -> 3.0.1
Date: Thu, 01 Oct 2026 23:40:27 +0000
Message-ID: <569234.patch.84107f603c79@nixpkgs.nixlore.dev>
In-Reply-To: <569234@nixpkgs.nixlore.dev>
References: <569234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569234/commits/84107f603c79e7ebd8b95aae63e8e84b09c7e9cd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dash-bootstrap-templates/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dash-bootstrap-templates/default.nix b/pkgs/development/python-modules/dash-bootstrap-templates/default.nix
index 53fcc3616554..961c3f1a378a 100644
--- a/pkgs/development/python-modules/dash-bootstrap-templates/default.nix
+++ b/pkgs/development/python-modules/dash-bootstrap-templates/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "dash-bootstrap-templates";
-  version = "2.1.0";
+  version = "3.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "AnnMarieW";
     repo = "dash-bootstrap-templates";
     tag = "V${version}";
-    hash = "sha256-B7iyN4sJA6DmoLf3DpFEONDe5tUd4cBlDIH4E7JtULk=";
+    hash = "sha256-GYL8shd8B5kdBhjurirtAMBIbPyQNbZL4+3WyTn2Qsw=";
   };
   build-system = [
     setuptools
