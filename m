From: "Marcel" <me@m4rc3l.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lexbor: 3.0.0 -> 3.0.0-unstable-2026-05-26
Date: Sun, 05 Jul 2026 20:38:46 +0000
Message-ID: <538778.patch.de47f3d3a88d@nixpkgs.nixlore.dev>
In-Reply-To: <538778@nixpkgs.nixlore.dev>
References: <538778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538778/commits/de47f3d3a88dd771dd446ef12a36426a8e893d1f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f919ccb9b9579dfa40db479393e9d164b601a17f)
---
 pkgs/by-name/le/lexbor/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/le/lexbor/package.nix b/pkgs/by-name/le/lexbor/package.nix
index 71df48fb8a5a..46c661507a37 100644
--- a/pkgs/by-name/le/lexbor/package.nix
+++ b/pkgs/by-name/le/lexbor/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lexbor";
-  version = "3.0.0";
+  version = "3.0.0-unstable-2026-05-26";
 
   src = fetchFromGitHub {
     owner = "lexbor";
     repo = "lexbor";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-P5ng/9lkjaWlZmyFzd3MpN39qBqhe8Rlkb/vv3cZ1MI=";
+    rev = "393e96313aed03c1d83f441479fc7507b9db9804";
+    hash = "sha256-k/5JtruXdIHZZ/7Mg66yydslpxNxXKSmlaCNcRf/bXE='";
   };
 
   nativeBuildInputs = [
