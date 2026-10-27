From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.hueble: 2.2.3 -> 2.3.0
Date: Tue, 27 Oct 2026 23:00:13 +0000
Message-ID: <579834.patch.9a4b440fe4f6@nixpkgs.nixlore.dev>
In-Reply-To: <579834@nixpkgs.nixlore.dev>
References: <579834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579834/commits/9a4b440fe4f6cbdb516b75335137f4ccc4afc34f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hueble/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hueble/default.nix b/pkgs/development/python-modules/hueble/default.nix
index 9dc11846e5af..71bb1a2fcd28 100644
--- a/pkgs/development/python-modules/hueble/default.nix
+++ b/pkgs/development/python-modules/hueble/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "hueble";
-  version = "2.2.3";
+  version = "2.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "flip-dots";
     repo = "HueBLE";
     tag = "v${version}";
-    hash = "sha256-YWBwJHCvPMRgkB8ssTeJacMG9nEGVDWfwYY52T4E07E=";
+    hash = "sha256-a6lWgcRI+0PvTZ7D2g/c6lbDi+VDUSysjox0032J9qE=";
   };
 
   build-system = [ setuptools ];
