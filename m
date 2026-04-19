From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] owi: 0.2-unstable-2026-04-08 -> 0.2-unstable-2026-04-18
Date: Sun, 19 Apr 2026 00:15:32 +0000
Message-ID: <511272.patch.d3275fd5297b@nixpkgs.nixlore.dev>
In-Reply-To: <511272@nixpkgs.nixlore.dev>
References: <511272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511272/commits/d3275fd5297bc83677070367bebd03ecc6907369
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ow/owi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ow/owi/package.nix b/pkgs/by-name/ow/owi/package.nix
index 7a516efd3dd7..c072dcc41ec3 100644
--- a/pkgs/by-name/ow/owi/package.nix
+++ b/pkgs/by-name/ow/owi/package.nix
@@ -15,14 +15,14 @@ let
 in
 ocamlPackages.buildDunePackage {
   pname = "owi";
-  version = "0.2-unstable-2026-04-08";
+  version = "0.2-unstable-2026-04-18";
 
   src = fetchFromGitHub {
     owner = "ocamlpro";
     repo = "owi";
-    rev = "8357ccd5a43d1e2f9d5648a96286c6b8e6b59b37";
+    rev = "19bfe6f8766d860c4a20a6c3fb18f6b9fd0bde50";
     fetchSubmodules = true;
-    hash = "sha256-4QOUX8iwn826g2rB2fwsFZhrzViZsKONXa5yxCFPT/8=";
+    hash = "sha256-+89ftleJVM2l46dF6UZaGsJnKJWmV1yTwXdRWlTLDZI=";
   };
 
   nativeBuildInputs = with ocamlPackages; [
