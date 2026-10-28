From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cinnamon-screensaver: 6.6.1 -> 6.8.1
Date: Wed, 28 Oct 2026 00:57:31 +0000
Message-ID: <579873.patch.f3ca3b36cc23@nixpkgs.nixlore.dev>
In-Reply-To: <579873@nixpkgs.nixlore.dev>
References: <579873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579873/commits/f3ca3b36cc236ab5a5916a47e618e29c8dfe58a6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ci/cinnamon-screensaver/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ci/cinnamon-screensaver/package.nix b/pkgs/by-name/ci/cinnamon-screensaver/package.nix
index d2a6b5d5aad5..3eb853c598e1 100644
--- a/pkgs/by-name/ci/cinnamon-screensaver/package.nix
+++ b/pkgs/by-name/ci/cinnamon-screensaver/package.nix
@@ -31,13 +31,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cinnamon-screensaver";
-  version = "6.6.1";
+  version = "6.8.1";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "cinnamon-screensaver";
     tag = finalAttrs.version;
-    hash = "sha256-NK33cIrcTicLs59eJ550FghjuWS93yD642ObAS55Dtk=";
+    hash = "sha256-boeCos+btHcCwdXYIspChIVzWqS+QDNLVet2K0/BuKk=";
   };
 
   patches = [
