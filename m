From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zathuraPkgs.zathura_core: 2026.10.4 -> 2026.10.23
Date: Sat, 31 Oct 2026 22:56:19 +0000
Message-ID: <581570.patch.039e296d78e2@nixpkgs.nixlore.dev>
In-Reply-To: <581570@nixpkgs.nixlore.dev>
References: <581570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581570/commits/039e296d78e2e8b6a3ca3a119ea89bb8c89aa2e5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/zathura/core/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/zathura/core/default.nix b/pkgs/applications/misc/zathura/core/default.nix
index 07c8a6ce2bd8..23d729fc855d 100644
--- a/pkgs/applications/misc/zathura/core/default.nix
+++ b/pkgs/applications/misc/zathura/core/default.nix
@@ -36,7 +36,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "zathura";
-  version = "2026.10.4";
+  version = "2026.10.23";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -45,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "pwmt";
     repo = "zathura";
     tag = finalAttrs.version;
-    hash = "sha256-g3FWbuPI2fhBHIHRynDiRjB0eZOf4nAcVfg/OA2EEPw=";
+    hash = "sha256-X0hMPUvJ7kzx+fyIibtNOYsk23lOhycRsuAZ+8ZKmA8=";
   };
 
   outputs = [
