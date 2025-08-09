From: "misilelab" <misileminecord@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docker-compose: 2.39.1 -> 2.39.3
Date: Sat, 09 Aug 2025 05:20:22 +0000
Message-ID: <432178.patch.9d470d08cb66@nixpkgs.nixlore.dev>
In-Reply-To: <432178@nixpkgs.nixlore.dev>
References: <432178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432178/commits/9d470d08cb66a76d2a7cb2a0b67a78b84b678cb4
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/docker/compose/releases/tag/v2.39.2
https://github.com/docker/compose/releases/tag/v2.39.3

Signed-off-by: misilelab <misileminecord@gmail.com>
---
 pkgs/applications/virtualization/docker/compose.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/virtualization/docker/compose.nix b/pkgs/applications/virtualization/docker/compose.nix
index 1464a1adeee5..cdc8c6b0939a 100644
--- a/pkgs/applications/virtualization/docker/compose.nix
+++ b/pkgs/applications/virtualization/docker/compose.nix
@@ -6,13 +6,13 @@
 
 buildGoModule rec {
   pname = "docker-compose";
-  version = "2.39.1";
+  version = "2.39.3";
 
   src = fetchFromGitHub {
     owner = "docker";
     repo = "compose";
     rev = "v${version}";
-    hash = "sha256-eEXBOlxqaOvpXp8jPbtI6qFLiiS1VZDts7DFXGJtfCA=";
+    hash = "sha256-QbfqAUgTrlHwwIBXjl3t8WLHjD2kr1T3nLTNozixpXw=";
   };
 
   postPatch = ''
@@ -20,7 +20,7 @@ buildGoModule rec {
     rm -rf pkg/e2e/
   '';
 
-  vendorHash = "sha256-191jlpjDBdusb4Zk+GateNjZa38bDrKjtonnZ4UnzFA=";
+  vendorHash = "sha256-5lPeahsamuMLdzcSTbRAjtATTIMd53VqnQ/nzwDqq6c=";
 
   ldflags = [
     "-X github.com/docker/compose/v2/internal.Version=${version}"
