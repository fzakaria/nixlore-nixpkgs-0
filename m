From: "Marc Philipp" <mail@marcphilipp.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] podman: 5.8.8 -> 5.8.9
Date: Wed, 14 Oct 2026 14:31:14 +0000
Message-ID: <574021.patch.071f0f5b556c@nixpkgs.nixlore.dev>
In-Reply-To: <574021@nixpkgs.nixlore.dev>
References: <574021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574021/commits/071f0f5b556cc23eddf2792ad257e7c7c072bc1e
X-GitHub-Login: marcphilipp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/podman/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/podman/package.nix b/pkgs/by-name/po/podman/package.nix
index 2cc4690a53f0..bf72af4e7c13 100644
--- a/pkgs/by-name/po/podman/package.nix
+++ b/pkgs/by-name/po/podman/package.nix
@@ -44,13 +44,13 @@ let
 in
 buildGoModule (finalAttrs: {
   pname = "podman";
-  version = "5.8.8";
+  version = "5.8.9";
 
   src = fetchFromGitHub {
     owner = "podman-container-tools";
     repo = "podman";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fl2/HyUh2EBbSw6O50H04Bltu2ZNF1Fay9XNNzKVpSE=";
+    hash = "sha256-nIWwG5QyIent0vJtEm8zDQLbqfTZmD4oKMbf2N5r2wA=";
   };
 
   patches = [
