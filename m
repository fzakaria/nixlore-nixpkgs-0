From: "svistoi" <svistoi@zohomailcloud.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scrutiny: 0.9.3 -> 0.9.5
Date: Tue, 06 Oct 2026 01:26:39 +0000
Message-ID: <570696.patch.c4471337cbee@nixpkgs.nixlore.dev>
In-Reply-To: <570696@nixpkgs.nixlore.dev>
References: <570696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570696/commits/c4471337cbee7f20c41bd1cb83cd736352d5db59
X-GitHub-Login: svistoi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scrutiny/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sc/scrutiny/package.nix b/pkgs/by-name/sc/scrutiny/package.nix
index 33308a0c047d..6942db18cda7 100644
--- a/pkgs/by-name/sc/scrutiny/package.nix
+++ b/pkgs/by-name/sc/scrutiny/package.nix
@@ -14,7 +14,7 @@ let
       pname = "${finalAttrs.pname}-webapp";
       src = "${finalAttrs.src}/webapp/frontend";
 
-      npmDepsHash = "sha256-1lOskHEU/3CmhQkUkQExryK6eMOSWvMI+Y+cX4Dlj98=";
+      npmDepsHash = "sha256-d8rK99cWgS24/+5Q6PT64LwmTDXRZb4at9rNDNI8vAQ=";
 
       buildPhase = ''
         runHook preBuild
@@ -35,18 +35,18 @@ let
 in
 buildGoModule (finalAttrs: {
   pname = "scrutiny";
-  version = "0.9.3";
+  version = "0.9.5";
 
   src = fetchFromGitHub {
     owner = "AnalogJ";
     repo = "scrutiny";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-UEHyrXm2hjw0YJ2tf1BmKhbdvYHvzI/9oungmDR7NwQ=";
+    hash = "sha256-WhValn6Wn36aSJq9WTO7lMhLfRos0R0T80364LADQEo=";
   };
 
   subPackages = "webapp/backend/cmd/scrutiny";
 
-  vendorHash = "sha256-4wLTDHo1sHLiYKYsGrJSuLt4tVQKlqBE7xQhukXiMLs=";
+  vendorHash = "sha256-UdQ9O/l32XgRZNR/vQeBJhhAGQ6vNvle/+DY1fi6XaY=";
 
   env.CGO_ENABLED = 0;
 
