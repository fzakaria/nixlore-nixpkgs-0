From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bean-add: add license
Date: Mon, 04 May 2026 09:42:15 +0000
Message-ID: <516406.patch.8659d3826e86@nixpkgs.nixlore.dev>
In-Reply-To: <516406@nixpkgs.nixlore.dev>
References: <516406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516406/commits/8659d3826e866dde044d5565ef5dcd0e4bbdf00f
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

source: https://github.com/simon-v/bean-add/blob/master/LICENSE
---
 pkgs/applications/office/beancount/bean-add.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/applications/office/beancount/bean-add.nix b/pkgs/applications/office/beancount/bean-add.nix
index 913ac85fcf0f..e3e80e2cbef5 100644
--- a/pkgs/applications/office/beancount/bean-add.nix
+++ b/pkgs/applications/office/beancount/bean-add.nix
@@ -28,10 +28,7 @@ stdenv.mkDerivation {
     homepage = "https://github.com/simon-v/bean-add/";
     description = "Beancount transaction entry assistant";
     mainProgram = "bean-add";
-
-    # The (only) source file states:
-    #   License: "Do what you feel is right, but don't be a jerk" public license.
-
+    license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ matthiasbeyer ];
   };
 }
