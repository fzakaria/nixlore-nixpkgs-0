From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mitsubishi-comfort: 0.6.2 -> 0.6.3
Date: Mon, 07 Dec 2026 11:06:22 +0000
Message-ID: <598714.patch.b745eb266ae5@nixpkgs.nixlore.dev>
In-Reply-To: <598714@nixpkgs.nixlore.dev>
References: <598714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598714/commits/b745eb266ae5c310c918fc962067de8fc1538652
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/mitsubishi-comfort/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mitsubishi-comfort/default.nix b/pkgs/development/python-modules/mitsubishi-comfort/default.nix
index 385e1f208cbb..34af447b7d72 100644
--- a/pkgs/development/python-modules/mitsubishi-comfort/default.nix
+++ b/pkgs/development/python-modules/mitsubishi-comfort/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "mitsubishi-comfort";
-  version = "0.6.2";
+  version = "0.6.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "nikolairahimi";
     repo = "mitsubishi-comfort";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-DvMEw8NdUrohBDvxQaRdOZSf3qlugsfMkV7nXLMUgCs=";
+    hash = "sha256-6Z+2U/9i5Pjcm/SzKIRK+j/nrsW3gstG3aIsk1APmqI=";
   };
 
   build-system = [ setuptools ];
