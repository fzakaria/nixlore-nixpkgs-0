From: "EnovaMaker" <enovamaker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nyx: add enovamaker as maintainer
Date: Sun, 18 Oct 2026 20:41:19 +0000
Message-ID: <575746.patch.c333438eb2ad@nixpkgs.nixlore.dev>
In-Reply-To: <575746@nixpkgs.nixlore.dev>
References: <575746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575746/commits/c333438eb2ad82297b2b0504fe6d518378caf1db
X-GitHub-Login: EnovaMaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nyx has had no maintainer since offlinehacker was dropped in e9cfcb3b
(maintainers: drop offline). I'm adopting it.

Assisted-by: Claude Code (Claude Sonnet 5.5)
---
 pkgs/by-name/ny/nyx/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ny/nyx/package.nix b/pkgs/by-name/ny/nyx/package.nix
index 5620551e560b..a10e43d301d8 100644
--- a/pkgs/by-name/ny/nyx/package.nix
+++ b/pkgs/by-name/ny/nyx/package.nix
@@ -28,6 +28,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     mainProgram = "nyx";
     homepage = "https://nyx.torproject.org/";
     license = lib.licenses.gpl3;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ enovamaker ];
   };
 })
