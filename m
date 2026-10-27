From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] roave-backward-compatibility-check: 8.23.0 -> 8.27.0
Date: Tue, 27 Oct 2026 09:17:14 +0000
Message-ID: <579594.patch.5bfae4628133@nixpkgs.nixlore.dev>
In-Reply-To: <579594@nixpkgs.nixlore.dev>
References: <579594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579594/commits/5bfae4628133b558a08a52457a328f6dcb9c2eeb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ro/roave-backward-compatibility-check/package.nix       | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ro/roave-backward-compatibility-check/package.nix b/pkgs/by-name/ro/roave-backward-compatibility-check/package.nix
index a50e679ba970..9838c0a3d5c4 100644
--- a/pkgs/by-name/ro/roave-backward-compatibility-check/package.nix
+++ b/pkgs/by-name/ro/roave-backward-compatibility-check/package.nix
@@ -7,16 +7,16 @@
 
 php.buildComposerProject2 (finalAttrs: {
   pname = "roave-backward-compatibility-check";
-  version = "8.23.0";
+  version = "8.27.0";
 
   src = fetchFromGitHub {
     owner = "Roave";
     repo = "BackwardCompatibilityCheck";
     tag = finalAttrs.version;
-    hash = "sha256-CiE6Yfj2lyVAOz6DhZHhqrvbkATponGUiZFXjdAjgeE=";
+    hash = "sha256-WiKOby+Vh7FiLlIBI3OC+59cSfmf/0IE0+S6DHJANv0=";
   };
 
-  vendorHash = "sha256-quVGTY6teiKTePFZUcX20aDoQ0ydNHqYuoR4H9Hc37E=";
+  vendorHash = "sha256-G/BZKF0rr4y4/2dk1PjgVFPyG+cA53dwP+SQ9gzOxLs=";
 
   nativeInstallCheckInputs = [
     versionCheckHook
