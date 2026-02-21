From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opam-publish: 2.7.1 -> 3.0.1
Date: Sat, 21 Feb 2026 02:23:26 +0000
Message-ID: <492647.patch.778944144f0a@nixpkgs.nixlore.dev>
In-Reply-To: <492647@nixpkgs.nixlore.dev>
References: <492647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492647/commits/778944144f0af86dc3a5de77ec0a35ebc84becb3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opam-publish/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/opam-publish/package.nix b/pkgs/by-name/op/opam-publish/package.nix
index fc68b05728ff..b965ce06df30 100644
--- a/pkgs/by-name/op/opam-publish/package.nix
+++ b/pkgs/by-name/op/opam-publish/package.nix
@@ -19,13 +19,13 @@ in
 
 buildDunePackage (finalAttrs: {
   pname = "opam-publish";
-  version = "2.7.1";
+  version = "3.0.1";
 
   src = fetchFromGitHub {
     owner = "ocaml-opam";
     repo = "opam-publish";
     tag = finalAttrs.version;
-    hash = "sha256-yaFkR+MxkN6/skXx9euKVjTGXk9DraxDj+/2XQuHK4I=";
+    hash = "sha256-/vKJrW907FIz8EA+ouIhEK2DUUctyTDKzeHl2CFAYUQ=";
   };
 
   buildInputs = [
