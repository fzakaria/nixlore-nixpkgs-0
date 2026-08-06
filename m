From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vicinae: drop whispersofthedawn as maintainer
Date: Thu, 06 Aug 2026 13:31:46 +0000
Message-ID: <549879.patch.987c86487c71@nixpkgs.nixlore.dev>
In-Reply-To: <549879@nixpkgs.nixlore.dev>
References: <549879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549879/commits/987c86487c713438d6d1a16ed3642746a8a2ecac
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2ad2fddbf39fb1b75755627f84490eb8a7ed0808)
---
 pkgs/by-name/vi/vicinae/package.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/vi/vicinae/package.nix b/pkgs/by-name/vi/vicinae/package.nix
index 90dcfe198c37..07305a7859d3 100644
--- a/pkgs/by-name/vi/vicinae/package.nix
+++ b/pkgs/by-name/vi/vicinae/package.nix
@@ -113,10 +113,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Native, fast, extensible launcher for the desktop";
     homepage = "https://github.com/vicinaehq/vicinae";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [
-      whispersofthedawn
-      zstg
-    ];
+    maintainers = with lib.maintainers; [ zstg ];
     platforms = lib.platforms.linux;
     mainProgram = "vicinae";
   };
