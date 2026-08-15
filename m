From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nasctui: 1.0.4 -> 1.0.5
Date: Sat, 15 Aug 2026 19:43:13 +0000
Message-ID: <553082.patch.4b30651eb224@nixpkgs.nixlore.dev>
In-Reply-To: <553082@nixpkgs.nixlore.dev>
References: <553082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553082/commits/4b30651eb224d2bde85194af87de2aba62bc2dd1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/nasctui/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/na/nasctui/package.nix b/pkgs/by-name/na/nasctui/package.nix
index 854730a17c13..457ffa6d254b 100644
--- a/pkgs/by-name/na/nasctui/package.nix
+++ b/pkgs/by-name/na/nasctui/package.nix
@@ -8,13 +8,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "nasctui";
-  version = "1.0.4";
+  version = "1.0.5";
 
   src = fetchFromGitHub {
     owner = "parnoldx";
     repo = "nascTUI";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-h9tdoQv/Uj9r3RSvmUBGa+aFHxAlhpy4yIrKhrg/aAE=";
+    hash = "sha256-tR9widOs0/ZO/dP9KidqieXyiKqssEd/9umK0Z8c5uM=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/src";
