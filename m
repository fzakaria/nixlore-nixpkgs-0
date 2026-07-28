From: "Mattheish" <20863082+Mattheish@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] system76-scheduler: update to 2.0.2-unstable-2026-07-22
Date: Tue, 28 Jul 2026 21:54:15 +0000
Message-ID: <546841.patch.631acbc95a29@nixpkgs.nixlore.dev>
In-Reply-To: <546841@nixpkgs.nixlore.dev>
References: <546841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546841/commits/631acbc95a29ad98a632dccee453035beeac3822
X-GitHub-Login: Mattheish
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes continuous crashing by including pipewire-rs 0.10.0 bump.
---
 pkgs/by-name/sy/system76-scheduler/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sy/system76-scheduler/package.nix b/pkgs/by-name/sy/system76-scheduler/package.nix
index c92b38081820..791deab16cfd 100644
--- a/pkgs/by-name/sy/system76-scheduler/package.nix
+++ b/pkgs/by-name/sy/system76-scheduler/package.nix
@@ -9,7 +9,7 @@
 }:
 
 let
-  version = "2.0.2-unstable-2025-01-15";
+  version = "2.0.2-unstable-2026-07-22";
 in
 rustPlatform.buildRustPackage {
   pname = "system76-scheduler";
@@ -17,11 +17,11 @@ rustPlatform.buildRustPackage {
   src = fetchFromGitHub {
     owner = "pop-os";
     repo = "system76-scheduler";
-    rev = "b0b7e98b0dbd2cd05e9fe80829e7083048202da7";
-    hash = "sha256-I+LN7Q5/VQ203Vk0eKM4HZw8oSS0bkcY/wIWbu4hPnI=";
+    rev = "8651bbf74bcfc8a46443b30199b380e12defa97e";
+    hash = "sha256-V8NGJzlWvhnd5LPCjOfaB/eIXGFJDZWYhQYov1RDxkw=";
   };
 
-  cargoHash = "sha256-rTe016jxRdL3xOw6yHz8btyfnecGuPTIashKQustYP0=";
+  cargoHash = "sha256-+heUUihZaETojlyrl+nul3/KuXG88WxRzNXVgsVvaFA=";
 
   nativeBuildInputs = [
     pkg-config
