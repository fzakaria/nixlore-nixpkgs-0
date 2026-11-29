From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] podman: 5.8.9 -> 5.8.11
Date: Sun, 29 Nov 2026 20:35:57 +0000
Message-ID: <595212.patch.00f24e64cdd9@nixpkgs.nixlore.dev>
In-Reply-To: <595212@nixpkgs.nixlore.dev>
References: <595212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595212/commits/00f24e64cdd99a652ece73096e65d20ce7c23a56
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/podman-container-tools/podman/releases/tag/v5.8.10
Changelog: https://github.com/podman-container-tools/podman/releases/tag/v5.8.11
---
 pkgs/by-name/po/podman/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/podman/package.nix b/pkgs/by-name/po/podman/package.nix
index 47c2dec2b40e..fec4ac74077a 100644
--- a/pkgs/by-name/po/podman/package.nix
+++ b/pkgs/by-name/po/podman/package.nix
@@ -42,13 +42,13 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "podman";
-  version = "5.8.9";
+  version = "5.8.11";
 
   src = fetchFromGitHub {
     owner = "containers";
     repo = "podman";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-nIWwG5QyIent0vJtEm8zDQLbqfTZmD4oKMbf2N5r2wA=";
+    hash = "sha256-xrm0EYWge8hlfc+ymh4Gpqy2feG2Nz+7ZlWvewHL9NM=";
   };
 
   patches = [
