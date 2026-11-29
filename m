From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] newelle: 1.6.1 -> 1.6.2
Date: Sun, 29 Nov 2026 19:56:00 +0000
Message-ID: <595195.patch.22c419af39fb@nixpkgs.nixlore.dev>
In-Reply-To: <595195@nixpkgs.nixlore.dev>
References: <595195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595195/commits/22c419af39fbbc737e2383048cacb36662441cf9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/newelle/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/newelle/package.nix b/pkgs/by-name/ne/newelle/package.nix
index a73078540420..474072538c52 100644
--- a/pkgs/by-name/ne/newelle/package.nix
+++ b/pkgs/by-name/ne/newelle/package.nix
@@ -28,7 +28,7 @@ let
     }
   );
 
-  version = "1.6.1";
+  version = "1.6.2";
 in
 pythonPackages.buildPythonApplication {
   pname = "newelle";
@@ -39,7 +39,7 @@ pythonPackages.buildPythonApplication {
     owner = "qwersyk";
     repo = "Newelle";
     tag = version;
-    hash = "sha256-myVEdqIcAKx+RAoy3h4rmhW+vYAlBwnXTa8uiwvLfiY=";
+    hash = "sha256-qAUioQZ9HWo4nm2+OrGuSAuGSttRDTbWU61UOtpG50I=";
   };
 
   postPatch = ''
