From: "Marc Philipp" <mail@marcphilipp.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] podman: 5.8.8 -> 5.8.9
Date: Fri, 16 Oct 2026 07:20:53 +0000
Message-ID: <574740.patch.d607a24266e9@nixpkgs.nixlore.dev>
In-Reply-To: <574740@nixpkgs.nixlore.dev>
References: <574740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574740/commits/d607a24266e99978c597f955b6388101c90c55b1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 071f0f5b556cc23eddf2792ad257e7c7c072bc1e)
---
 pkgs/by-name/po/podman/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/podman/package.nix b/pkgs/by-name/po/podman/package.nix
index 0eb18959fbbd..47c2dec2b40e 100644
--- a/pkgs/by-name/po/podman/package.nix
+++ b/pkgs/by-name/po/podman/package.nix
@@ -42,13 +42,13 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "podman";
-  version = "5.8.8";
+  version = "5.8.9";
 
   src = fetchFromGitHub {
     owner = "containers";
     repo = "podman";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fl2/HyUh2EBbSw6O50H04Bltu2ZNF1Fay9XNNzKVpSE=";
+    hash = "sha256-nIWwG5QyIent0vJtEm8zDQLbqfTZmD4oKMbf2N5r2wA=";
   };
 
   patches = [
