From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] faugus-launcher: 2.5.9 -> 2.6.1
Date: Thu, 03 Dec 2026 23:58:47 +0000
Message-ID: <597264.patch.1a858a3adef3@nixpkgs.nixlore.dev>
In-Reply-To: <597264@nixpkgs.nixlore.dev>
References: <597264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597264/commits/1a858a3adef37c7a730240354ad776b7cd3cfc21
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Faugus/faugus-launcher/releases/tag/2.6.1
---
 pkgs/by-name/fa/faugus-launcher/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fa/faugus-launcher/package.nix b/pkgs/by-name/fa/faugus-launcher/package.nix
index 84fbec7935d2..2f6576e0c76b 100644
--- a/pkgs/by-name/fa/faugus-launcher/package.nix
+++ b/pkgs/by-name/fa/faugus-launcher/package.nix
@@ -26,13 +26,13 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "faugus-launcher";
-  version = "2.5.9";
+  version = "2.6.1";
 
   src = fetchFromGitHub {
     owner = "Faugus";
     repo = "faugus-launcher";
     tag = finalAttrs.version;
-    hash = "sha256-EmwQN196wrI5Hrkz4yOryft1KAml4DKhC4O4wHIl5jY=";
+    hash = "sha256-1a43XJwGZ3BAdtVbtE3abNBMa3wttkBfUiSC1g3H+nk=";
   };
 
   postPatch = ''
