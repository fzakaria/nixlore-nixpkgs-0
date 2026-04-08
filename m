From: "kilianar" <mail@kilianar.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ausweisapp: 2.4.1 -> 2.5.1
Date: Wed, 08 Apr 2026 13:13:30 +0000
Message-ID: <507946.patch.8500cee08350@nixpkgs.nixlore.dev>
In-Reply-To: <507946@nixpkgs.nixlore.dev>
References: <507946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507946/commits/8500cee083504c110df932e49f840c09374414ab
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Governikus/AusweisApp/releases/tag/2.5.1
---
 pkgs/by-name/au/ausweisapp/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/au/ausweisapp/package.nix b/pkgs/by-name/au/ausweisapp/package.nix
index 98a92fc9aff6..1392c62ec91e 100644
--- a/pkgs/by-name/au/ausweisapp/package.nix
+++ b/pkgs/by-name/au/ausweisapp/package.nix
@@ -8,16 +8,17 @@
   qt6,
   pcsclite,
   gitUpdater,
+  llhttp,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "ausweisapp";
-  version = "2.4.1";
+  version = "2.5.1";
 
   src = fetchFromGitHub {
     owner = "Governikus";
     repo = "AusweisApp2";
     rev = finalAttrs.version;
-    hash = "sha256-cLKF5QYDPngvN6+3p7B8YO/MYvDfD1fbnyEMZPmjj8w=";
+    hash = "sha256-R+2swDzIHlgE0kVonoYQih8r8p38RN7bqkbb+WB1hCc=";
   };
 
   postPatch = ''
@@ -39,6 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   buildInputs = [
+    llhttp
     pcsclite
     qt6.qtscxml
     qt6.qtsvg
