From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] glitchtip.frontend: 6.2.0 -> 6.2.6
Date: Fri, 14 Aug 2026 00:48:57 +0000
Message-ID: <552485.patch.e88808626deb@nixpkgs.nixlore.dev>
In-Reply-To: <552485@nixpkgs.nixlore.dev>
References: <552485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552485/commits/e88808626deb51ef4bbb52fbe793e16d5521524a
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/glitchtip/glitchtip-frontend/-/compare/v6.2.0...6.2.6

Changelog: https://gitlab.com/glitchtip/glitchtip-frontend/-/releases/v6.2.1
Changelog: https://gitlab.com/glitchtip/glitchtip-frontend/-/releases/v6.2.2
Changelog: https://gitlab.com/glitchtip/glitchtip-frontend/-/releases/v6.2.3
Changelog: https://gitlab.com/glitchtip/glitchtip-frontend/-/releases/v6.2.4
Changelog: https://gitlab.com/glitchtip/glitchtip-frontend/-/releases/v6.2.5
Changelog: https://gitlab.com/glitchtip/glitchtip-frontend/-/releases/v6.2.6
---
 pkgs/by-name/gl/glitchtip/frontend.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gl/glitchtip/frontend.nix b/pkgs/by-name/gl/glitchtip/frontend.nix
index e3b4406c9d5f..ccb9235ec6ee 100644
--- a/pkgs/by-name/gl/glitchtip/frontend.nix
+++ b/pkgs/by-name/gl/glitchtip/frontend.nix
@@ -10,13 +10,13 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "glitchtip-frontend";
-  version = "6.2.0";
+  version = "6.2.6";
 
   src = fetchFromGitLab {
     owner = "glitchtip";
     repo = "glitchtip-frontend";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-iKY1w9lmfuyvDblH/TlnUwAnda17qWGxmx1qtmQRENg=";
+    hash = "sha256-i4ZlIyWIlRIW7bOu8Ae+3Yu84VBHacW0rnkLvd7D0Lk=";
   };
 
   nodejs = nodejs_22;
@@ -26,7 +26,7 @@ buildNpmPackage (finalAttrs: {
     name = "${finalAttrs.pname}-${finalAttrs.version}-npm-deps";
     inherit (finalAttrs) src;
     fetcherVersion = 2;
-    hash = "sha256-xobZg0Hc+Yi9+q6kMwuKtBb4pjdYNS4T9VdFy5hARlw=";
+    hash = "sha256-6+YQoMEg9jTOzzOdDQoJCbuvQtaVLIm54olzxKiR+5g=";
   };
 
   postPatch = ''
