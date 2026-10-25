From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dnote: 0.16.0 -> 0.17.0
Date: Sun, 25 Oct 2026 03:45:04 +0000
Message-ID: <578617.patch.758b4c8c4a92@nixpkgs.nixlore.dev>
In-Reply-To: <578617@nixpkgs.nixlore.dev>
References: <578617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578617/commits/758b4c8c4a92ee6bc391050e5802e44b13ab2fa8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dn/dnote/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/dn/dnote/package.nix b/pkgs/by-name/dn/dnote/package.nix
index cf4baf62e0a1..92c9682bbb5d 100644
--- a/pkgs/by-name/dn/dnote/package.nix
+++ b/pkgs/by-name/dn/dnote/package.nix
@@ -15,13 +15,13 @@
 
 buildGoModule rec {
   pname = "dnote";
-  version = "0.16.0";
+  version = "0.17.0";
 
   src = fetchFromGitHub {
     owner = "dnote";
     repo = "dnote";
     tag = "cli-v${version}";
-    hash = "sha256-so86Pit8/JeO/qwoOCZp8gY/E/HwhiDi6nzye2AM33A=";
+    hash = "sha256-wQC3RbuT7MO6GWGQUmMTtZy88ZPBAyuPtKO49hMnhvw=";
   };
 
   postPatch = ''
@@ -33,7 +33,7 @@ buildGoModule rec {
     inherit version src;
     pname = "${pname}-webui";
     sourceRoot = "${src.name}/pkg/server/assets";
-    hash = "sha256-yq55iO3Svqbjah9HdWfSicJISNEipxUkNDD1KJ7ZUhY=";
+    hash = "sha256-Hc9304vz9hwBvq/D5YaNNuke0AltFnlSCgnUZ/0j/x4=";
   };
 
   overrideModAttrs = oldAttrs: {
@@ -106,7 +106,7 @@ buildGoModule rec {
 
   checkFlags = [ "-p 1" ];
 
-  vendorHash = "sha256-PExF+1SWcCROmthzo1e8Y7zqhW780GufYe35l0FRhxY=";
+  vendorHash = "sha256-YURzSakmtgkb02ptcEyhyyxxlQV6EgBKmZ8Bl/MvrrA=";
 
   nativeInstallCheckInputs = [
     versionCheckHook
