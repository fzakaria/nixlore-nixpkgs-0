From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.openinference-semantic-conventions: 0.1.32 -> 0.1.48
Date: Wed, 09 Sep 2026 01:58:39 +0000
Message-ID: <561483.patch.99d7383ea378@nixpkgs.nixlore.dev>
In-Reply-To: <561483@nixpkgs.nixlore.dev>
References: <561483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561483/commits/99d7383ea378bf753eada2718947731faa5118b7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../openinference-semantic-conventions/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/openinference-semantic-conventions/default.nix b/pkgs/development/python-modules/openinference-semantic-conventions/default.nix
index fbbd8eb952d9..358237b5ca91 100644
--- a/pkgs/development/python-modules/openinference-semantic-conventions/default.nix
+++ b/pkgs/development/python-modules/openinference-semantic-conventions/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "openinference-semantic-conventions";
-  version = "0.1.32";
+  version = "0.1.48";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Arize-ai";
     repo = "openinference";
     tag = "python-openinference-semantic-conventions-v${finalAttrs.version}";
-    hash = "sha256-rEF7Ijx3Zo3NHywFJFa5+QpXZjIWOvkQBie+54v/f8A=";
+    hash = "sha256-n6ZCoMF7joxrImgVPLAsF94OEBWZi+AV8jhMeZl/Dys=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/python/${finalAttrs.pname}";
