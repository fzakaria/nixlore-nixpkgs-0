From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.pacomb: 1.4.3 -> 1.4.4
Date: Tue, 28 Jul 2026 01:02:16 +0000
Message-ID: <546508.patch.35e8276463bc@nixpkgs.nixlore.dev>
In-Reply-To: <546508@nixpkgs.nixlore.dev>
References: <546508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546508/commits/35e8276463bc8bd221d5c123001738ebcc1f414b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/pacomb/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/pacomb/default.nix b/pkgs/development/ocaml-modules/pacomb/default.nix
index 05539235afd5..cea4fec07eb4 100644
--- a/pkgs/development/ocaml-modules/pacomb/default.nix
+++ b/pkgs/development/ocaml-modules/pacomb/default.nix
@@ -8,12 +8,12 @@
 
 buildDunePackage (finalAttrs: {
   pname = "pacomb";
-  version = "1.4.3";
+  version = "1.4.4";
   src = fetchFromGitHub {
     owner = "craff";
     repo = "pacomb";
     tag = finalAttrs.version;
-    hash = "sha256-iS5H/xnMqZjSvrvj5YkBP8j/ChIn/xbQ9xa7WipBUvQ=";
+    hash = "sha256-wd/81NXXrKLq+SQI2E1ddcIld5tCCdSA9EYfdv8pkE0=";
   };
   buildInputs = [
     ppxlib
