From: =?utf-8?q?Annt=C3=B3in_Wilkinson?= <anntoin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] keymapper: 5.3.1 -> 5.6.0
Date: Wed, 15 Jul 2026 21:05:05 +0000
Message-ID: <542364.patch.94c985c4ed5e@nixpkgs.nixlore.dev>
In-Reply-To: <542364@nixpkgs.nixlore.dev>
References: <542364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542364/commits/94c985c4ed5e0bbe7634e4a628b63639077146e7
X-GitHub-Login: Anntoin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add anntoin as maintainer.

https://github.com/houmain/keymapper/blob/5.6.0/CHANGELOG.md

Assisted-by: Hermes Agent (glm-5.2 via ollama-cloud)
---
 pkgs/by-name/ke/keymapper/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ke/keymapper/package.nix b/pkgs/by-name/ke/keymapper/package.nix
index 79d786145ee4..cac39957c211 100644
--- a/pkgs/by-name/ke/keymapper/package.nix
+++ b/pkgs/by-name/ke/keymapper/package.nix
@@ -17,13 +17,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "keymapper";
-  version = "5.3.1";
+  version = "5.6.0";
 
   src = fetchFromGitHub {
     owner = "houmain";
     repo = "keymapper";
     tag = finalAttrs.version;
-    hash = "sha256-YKfKgsrjDrskLEoYCSRMYco7+7E/sgXFAMEwwm7rs7w=";
+    hash = "sha256-0GadjBGgawn0V+PV04R6ULmanNUF7R14N/jHhObcTzM=";
   };
 
   # all the following must be in nativeBuildInputs
@@ -47,8 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/houmain/keymapper";
     license = lib.licenses.gpl3Only;
     mainProgram = "keymapper";
-    maintainers = [
-    ];
+    maintainers = with lib.maintainers; [ anntoin ];
     platforms = lib.platforms.linux;
   };
 })
