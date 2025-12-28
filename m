From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] age: 1.2.1 -> 1.3.1
Date: Sun, 28 Dec 2025 14:45:11 +0000
Message-ID: <474814.patch.258e4c562548@nixpkgs.nixlore.dev>
In-Reply-To: <474814@nixpkgs.nixlore.dev>
References: <474814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474814/commits/258e4c562548973a2b3e775a0cd5c20a216fd2d3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/FiloSottile/age/releases/tag/v1.3.0
Changelog: https://github.com/FiloSottile/age/releases/tag/v1.3.1
Diff: https://github.com/FiloSottile/age/compare/v1.2.1...v1.3.1
(cherry picked from commit d3d6406638bab53bf5d1f4c3a432798365a44b64)
---
 pkgs/by-name/ag/age/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ag/age/package.nix b/pkgs/by-name/ag/age/package.nix
index 1b7fb1058aa1..9ac09fee82be 100644
--- a/pkgs/by-name/ag/age/package.nix
+++ b/pkgs/by-name/ag/age/package.nix
@@ -18,21 +18,21 @@
 
 buildGoModule (final: {
   pname = "age";
-  version = "1.2.1";
+  version = "1.3.1";
 
   src = fetchFromGitHub {
     owner = "FiloSottile";
     repo = "age";
     tag = "v${final.version}";
-    hash = "sha256-9ZJdrmqBj43zSvStt0r25wjSfnvitdx3GYtM3urHcaA=";
+    hash = "sha256-Qs/q3zQYV0PukABBPf/aU5V1oOhw95NG6K301VYJk8A=";
   };
 
-  vendorHash = "sha256-ilRLEV7qOBZbqzg2XQi4kt0JAb/1ftT4JmahYT0zSRU=";
+  vendorHash = "sha256-iVDkYXXR2pXlUVywPgVRNMORxOOEhAmzpSM0xqSQMSQ=";
 
   ldflags = [
     "-s"
     "-w"
-    "-X main.Version=${final.version}"
+    "-X main.Version=v${final.version}"
   ];
 
   nativeBuildInputs = [ installShellFiles ];
