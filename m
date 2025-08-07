From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dialect: 2.5.0 -> 2.6.1
Date: Thu, 07 Aug 2025 21:40:58 +0000
Message-ID: <431851.patch.daa7ca5bdd8e@nixpkgs.nixlore.dev>
In-Reply-To: <431851@nixpkgs.nixlore.dev>
References: <431851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431851/commits/daa7ca5bdd8e8f176ff9c3a1a3521d6666420046
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/dialect-app/dialect/compare/refs/tags/2.5.0...refs/tags/2.6.1
---
 pkgs/by-name/di/dialect/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/di/dialect/package.nix b/pkgs/by-name/di/dialect/package.nix
index b119fccc63be..38f434aecc5f 100644
--- a/pkgs/by-name/di/dialect/package.nix
+++ b/pkgs/by-name/di/dialect/package.nix
@@ -16,12 +16,13 @@
   glib-networking,
   libadwaita,
   libsecret,
+  libspelling,
   nix-update-script,
 }:
 
 python3.pkgs.buildPythonApplication rec {
   pname = "dialect";
-  version = "2.5.0";
+  version = "2.6.1";
   pyproject = false; # built with meson
 
   src = fetchFromGitHub {
@@ -29,7 +30,7 @@ python3.pkgs.buildPythonApplication rec {
     repo = "dialect";
     tag = version;
     fetchSubmodules = true;
-    hash = "sha256-TWXJlzuSBy+Ij3s0KS02bh8vdXP10hQpgdz4QMTLf/Q=";
+    hash = "sha256-Gy5KlcY22ykoWUzVk6w46SLndOmEQxMCcvo1ClMq0LM=";
   };
 
   nativeBuildInputs = [
@@ -52,6 +53,7 @@ python3.pkgs.buildPythonApplication rec {
     glib-networking
     libadwaita
     libsecret
+    libspelling
   ];
 
   dependencies = with python3.pkgs; [
