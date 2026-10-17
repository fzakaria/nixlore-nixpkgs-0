From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.resend: 2.49.1 -> 2.50.0
Date: Sat, 17 Oct 2026 13:18:35 +0000
Message-ID: <575256.patch.dc3e098e95e4@nixpkgs.nixlore.dev>
In-Reply-To: <575256@nixpkgs.nixlore.dev>
References: <575256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575256/commits/dc3e098e95e4347f8327603f384ed3d1117979c2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/resend/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/resend/default.nix b/pkgs/development/python-modules/resend/default.nix
index 78cb9ca95554..f41cab2e3fd8 100644
--- a/pkgs/development/python-modules/resend/default.nix
+++ b/pkgs/development/python-modules/resend/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "resend";
-  version = "2.49.1";
+  version = "2.50.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "resend";
     repo = "resend-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-XLgW3r4SAEApo1wfOFAyIFBsjvx/ytFKlt5o1wcu7EA=";
+    hash = "sha256-WtQeKZFoLijS5BErmYamR/uA1Egbm5qy6R3dNnQAXnk=";
   };
 
   build-system = [ setuptools ];
