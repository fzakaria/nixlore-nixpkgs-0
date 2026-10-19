From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] muse: 4.2.1 -> 4.3.1
Date: Mon, 19 Oct 2026 08:52:41 +0000
Message-ID: <575887.patch.4994eb7925a2@nixpkgs.nixlore.dev>
In-Reply-To: <575887@nixpkgs.nixlore.dev>
References: <575887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575887/commits/4994eb7925a2be49283c528378b857caa41431cf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/muse/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mu/muse/package.nix b/pkgs/by-name/mu/muse/package.nix
index fa002cccd2dd..2762d0179162 100644
--- a/pkgs/by-name/mu/muse/package.nix
+++ b/pkgs/by-name/mu/muse/package.nix
@@ -26,13 +26,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "muse-sequencer";
-  version = "4.2.1";
+  version = "4.3.1";
 
   src = fetchFromGitHub {
     owner = "muse-sequencer";
     repo = "muse";
     tag = finalAttrs.version;
-    hash = "sha256-LxibuqopMHuKEfTWXSEXc1g3wTm2F3NQRiV71FHvaY0=";
+    hash = "sha256-lxLTLPzrUSd2poyJI4uqCp2ppX5wWat2d4hI6HvOEE4=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/src";
