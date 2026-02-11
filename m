From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] olympus-unwrapped: 26.02.04.01 -> 26.02.04.03
Date: Wed, 11 Feb 2026 04:07:17 +0000
Message-ID: <489312.patch.0dce1231e003@nixpkgs.nixlore.dev>
In-Reply-To: <489312@nixpkgs.nixlore.dev>
References: <489312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489312/commits/0dce1231e0038174a4715b872167b48fcf7bade3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ol/olympus-unwrapped/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ol/olympus-unwrapped/package.nix b/pkgs/by-name/ol/olympus-unwrapped/package.nix
index 090351db7fc7..a27663030f35 100644
--- a/pkgs/by-name/ol/olympus-unwrapped/package.nix
+++ b/pkgs/by-name/ol/olympus-unwrapped/package.nix
@@ -31,9 +31,9 @@ let
 
   phome = "$out/lib/olympus";
   # The following variables are to be updated by the update script.
-  version = "26.02.04.01";
-  buildId = "5465"; # IMPORTANT: This line is matched with regex in update.sh.
-  rev = "93a53820c73b9cda123d9d5e622157d22d0873d4";
+  version = "26.02.04.03";
+  buildId = "5468"; # IMPORTANT: This line is matched with regex in update.sh.
+  rev = "f11768c2d470d0357a7e07cd3a031b081a6593ab";
 in
 buildDotnetModule {
   pname = "olympus-unwrapped";
@@ -44,7 +44,7 @@ buildDotnetModule {
     owner = "EverestAPI";
     repo = "Olympus";
     fetchSubmodules = true; # Required. See upstream's README.
-    hash = "sha256-rzoBREMGBOh7SjzObavq5+quLlsiytV7Elp3c8Fu/k8=";
+    hash = "sha256-38Rjii6+3DDvNcQQFuTAxY4Wh214QbE6q8yFLNUnAbc=";
   };
 
   nativeBuildInputs = [
