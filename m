From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freescout: 1.8.241 -> 1.8.250
Date: Mon, 05 Oct 2026 18:55:23 +0000
Message-ID: <570581.patch.6dbb4c1521b6@nixpkgs.nixlore.dev>
In-Reply-To: <570581@nixpkgs.nixlore.dev>
References: <570581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570581/commits/6dbb4c1521b6a5575abedc11008c6a20ca3b7781
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freescout/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fr/freescout/package.nix b/pkgs/by-name/fr/freescout/package.nix
index fe16b36fcbcc..3e1c4e3f6955 100644
--- a/pkgs/by-name/fr/freescout/package.nix
+++ b/pkgs/by-name/fr/freescout/package.nix
@@ -7,13 +7,13 @@
 stdenv.mkDerivation (finalAttrs: {
   preferLocalBuild = true;
   pname = "freescout";
-  version = "1.8.241";
+  version = "1.8.250";
 
   src = fetchFromGitHub {
     owner = "freescout-help-desk";
     repo = "freescout";
     tag = finalAttrs.version;
-    hash = "sha256-iHg9KSSksV4+ZbCn+aC0ubNDt91CbuZDK3K5Bf7qIi4=";
+    hash = "sha256-5yD959feabggJIwr5Sc/k1PGhJrgX2f6AEnhMJWDDH8=";
   };
 
   patches = [
