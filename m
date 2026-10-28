From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] zenoh-backend-filesystem: 1.10.1 -> 1.10.2
Date: Wed, 28 Oct 2026 23:14:29 +0000
Message-ID: <580286.patch.2daf60a7f60d@nixpkgs.nixlore.dev>
In-Reply-To: <580286@nixpkgs.nixlore.dev>
References: <580286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580286/commits/2daf60a7f60df8e65fc61e5eb2e8f1f2e772b7ad
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zenoh-backend-filesystem/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ze/zenoh-backend-filesystem/package.nix b/pkgs/by-name/ze/zenoh-backend-filesystem/package.nix
index d5a5c6a7659e..1de8a181044a 100644
--- a/pkgs/by-name/ze/zenoh-backend-filesystem/package.nix
+++ b/pkgs/by-name/ze/zenoh-backend-filesystem/package.nix
@@ -10,16 +10,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "zenoh-backend-filesystem";
-  version = "1.10.1"; # nixpkgs-update: no auto update
+  version = "1.10.2"; # nixpkgs-update: no auto update
 
   src = fetchFromGitHub {
     owner = "eclipse-zenoh";
     repo = "zenoh-backend-filesystem";
     tag = finalAttrs.version;
-    hash = "sha256-NJ++v4i47nOAKZim1AYsiMCNHFW57o4tyalAjc7Eetg=";
+    hash = "sha256-sb97CTD6qEPFhx47qLv08vkQ5UY0aBRzZSQdwoRIU5w=";
   };
 
-  cargoHash = "sha256-ijjNptt8ybKlwsDOmcyLATtAE+czsjnBy/Q4NwvWoHE=";
+  cargoHash = "sha256-rXxdcNjGS5wRnnWXRHBvB/C+twRJZcT8k8DLeckbjr0=";
 
   nativeBuildInputs = [
     pkg-config
