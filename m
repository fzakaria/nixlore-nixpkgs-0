From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.alcobar: 0.3.2 -> 0.4.0
Date: Fri, 23 Oct 2026 13:51:21 +0000
Message-ID: <577878.patch.57513a11ea24@nixpkgs.nixlore.dev>
In-Reply-To: <577878@nixpkgs.nixlore.dev>
References: <577878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577878/commits/57513a11ea247d9b075c4bc25d970a0aa4ed3098
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/alcobar/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/alcobar/default.nix b/pkgs/development/ocaml-modules/alcobar/default.nix
index 03f6ccfdd54d..3111a8b56d77 100644
--- a/pkgs/development/ocaml-modules/alcobar/default.nix
+++ b/pkgs/development/ocaml-modules/alcobar/default.nix
@@ -15,13 +15,13 @@
 
 buildDunePackage (finalAttrs: {
   pname = "alcobar";
-  version = "0.3.2";
+  version = "0.4.0";
   minimalOCamlVersion = "4.10";
   __structuredAttrs = true;
 
   src = fetchurl {
     url = "https://github.com/samoht/alcobar/releases/download/v${finalAttrs.version}/alcobar-${finalAttrs.version}.tbz";
-    hash = "sha256-GUJggepuCBkuo564L9ydusZ0DOwOCTlhBI4ze/ntZ+k=";
+    hash = "sha256-4ASlhN62YFtP+cZmY6yo8P8HjDkOuviBw+qgA70a7oE=";
   };
 
   propagatedBuildInputs = [
