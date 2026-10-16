From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gowitness: 3.1.1 -> 3.2.2
Date: Fri, 16 Oct 2026 11:31:57 +0000
Message-ID: <574809.patch.510f2ee13119@nixpkgs.nixlore.dev>
In-Reply-To: <574809@nixpkgs.nixlore.dev>
References: <574809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574809/commits/510f2ee1311917ec36e3b559382ffe0aa41b5829
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gowitness/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/gowitness/package.nix b/pkgs/by-name/go/gowitness/package.nix
index ec75718a3a1b..ef4a1a59d8fa 100644
--- a/pkgs/by-name/go/gowitness/package.nix
+++ b/pkgs/by-name/go/gowitness/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "gowitness";
-  version = "3.1.1";
+  version = "3.2.2";
 
   src = fetchFromGitHub {
     owner = "sensepost";
     repo = "gowitness";
     tag = finalAttrs.version;
-    hash = "sha256-XFzU2zqKyHO89LUIcbL1wRYNkFv/ps1UrobDqmhrVRY=";
+    hash = "sha256-nd9tlUEqKmPsSXWiH2FiQNs78H2YK9ld/qmJ+MCTuYU=";
   };
 
-  vendorHash = "sha256-B6T60o4kwezYH9OXJqbv8VrNpcfVghC+QiA+dmzuDVY=";
+  vendorHash = "sha256-CVQNidHA4H0pPHuwMw2DPVgLeuzoJE8mewsgp0o4EIA=";
 
   ldflags = [
     "-s"
