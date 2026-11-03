From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] squashfuse: 0.6.3 -> 0.6.5
Date: Tue, 03 Nov 2026 07:41:13 +0000
Message-ID: <582571.patch.fb711459ce17@nixpkgs.nixlore.dev>
In-Reply-To: <582571@nixpkgs.nixlore.dev>
References: <582571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582571/commits/fb711459ce17ed8b5e70023c08352746efe6e7c4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 21978791150038fd4907cd5cc4fe60cf76ce737c)
---
 pkgs/by-name/sq/squashfuse/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sq/squashfuse/package.nix b/pkgs/by-name/sq/squashfuse/package.nix
index e8bd2a540dbe..7108451f63db 100644
--- a/pkgs/by-name/sq/squashfuse/package.nix
+++ b/pkgs/by-name/sq/squashfuse/package.nix
@@ -16,13 +16,13 @@
 stdenv.mkDerivation (finalAttrs: {
 
   pname = "squashfuse";
-  version = "0.6.3";
+  version = "0.6.5";
 
   src = fetchFromGitHub {
     owner = "vasi";
     repo = "squashfuse";
     rev = finalAttrs.version;
-    sha256 = "sha256-P7YMKmuXGlWBFQlaclxWveVofC+tcerB6iqMvQpVdS0=";
+    sha256 = "sha256-Uu2ixX+FHXuUvpghf9T00kaX+kOoe52TTEwMR5ckjWw=";
   };
 
   nativeBuildInputs = [
