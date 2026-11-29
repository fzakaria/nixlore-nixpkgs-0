From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dnote: 0.17.0 -> 0.20.0
Date: Sun, 29 Nov 2026 08:18:55 +0000
Message-ID: <594939.patch.bf8fbda1e4c8@nixpkgs.nixlore.dev>
In-Reply-To: <594939@nixpkgs.nixlore.dev>
References: <594939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594939/commits/bf8fbda1e4c891cffe9dbf5338138942ab1aa055
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dn/dnote/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/dn/dnote/package.nix b/pkgs/by-name/dn/dnote/package.nix
index 92c9682bbb5d..89af66fb2e83 100644
--- a/pkgs/by-name/dn/dnote/package.nix
+++ b/pkgs/by-name/dn/dnote/package.nix
@@ -15,13 +15,13 @@
 
 buildGoModule rec {
   pname = "dnote";
-  version = "0.17.0";
+  version = "0.20.0";
 
   src = fetchFromGitHub {
     owner = "dnote";
     repo = "dnote";
     tag = "cli-v${version}";
-    hash = "sha256-wQC3RbuT7MO6GWGQUmMTtZy88ZPBAyuPtKO49hMnhvw=";
+    hash = "sha256-8C2eMiUeQ9RTOVkuOvmDcWNLHUoUt0TCA5nuwlu1bKU=";
   };
 
   postPatch = ''
@@ -33,7 +33,7 @@ buildGoModule rec {
     inherit version src;
     pname = "${pname}-webui";
     sourceRoot = "${src.name}/pkg/server/assets";
-    hash = "sha256-Hc9304vz9hwBvq/D5YaNNuke0AltFnlSCgnUZ/0j/x4=";
+    hash = "sha256-RN5tt/8jPN1BOyyk4knsewi4TL+jJF/WDIkjzs1AHkw=";
   };
 
   overrideModAttrs = oldAttrs: {
@@ -106,7 +106,7 @@ buildGoModule rec {
 
   checkFlags = [ "-p 1" ];
 
-  vendorHash = "sha256-YURzSakmtgkb02ptcEyhyyxxlQV6EgBKmZ8Bl/MvrrA=";
+  vendorHash = "sha256-7h6Or1TW4ITo5BQK9lUG97KSHoIXeY5LJOqYSyumntc=";
 
   nativeInstallCheckInputs = [
     versionCheckHook
