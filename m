From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.unstrctrd: 0.4 -> 0.5
Date: Sat, 26 Sep 2026 13:33:37 +0000
Message-ID: <567159.patch.242dcea3a9be@nixpkgs.nixlore.dev>
In-Reply-To: <567159@nixpkgs.nixlore.dev>
References: <567159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567159/commits/242dcea3a9be55e9cd6932c2869536486f2fd7b0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/unstrctrd/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/unstrctrd/default.nix b/pkgs/development/ocaml-modules/unstrctrd/default.nix
index 1426a68f14d3..851b4b642d49 100644
--- a/pkgs/development/ocaml-modules/unstrctrd/default.nix
+++ b/pkgs/development/ocaml-modules/unstrctrd/default.nix
@@ -15,11 +15,11 @@
 
 buildDunePackage rec {
   pname = "unstrctrd";
-  version = "0.4";
+  version = "0.5";
 
   src = fetchzip {
     url = "https://github.com/dinosaure/unstrctrd/releases/download/v${version}/unstrctrd-${version}.tbz";
-    hash = "sha256-CGcDqEr+VDTbDYkjxeYB6IFWiTkOTLJJl/Y2bHtv19g=";
+    hash = "sha256-WmjFDxgFTkOmHwcy+9aXBz688DvBBqSeevl2K3/Sv9Y=";
   };
 
   propagatedBuildInputs = [
