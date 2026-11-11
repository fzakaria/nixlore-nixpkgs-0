From: "Letgamer" <alexstephan005@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] burpsuite: add myself as a maintainer
Date: Wed, 11 Nov 2026 18:20:41 +0000
Message-ID: <586838.patch.dffea485cb50@nixpkgs.nixlore.dev>
In-Reply-To: <586838@nixpkgs.nixlore.dev>
References: <586838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586838/commits/dffea485cb50a6e396551f98e5f5fb691f6394fe
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/burpsuite/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/bu/burpsuite/package.nix b/pkgs/by-name/bu/burpsuite/package.nix
index 85af2d507178..edf8a8e8858c 100644
--- a/pkgs/by-name/bu/burpsuite/package.nix
+++ b/pkgs/by-name/bu/burpsuite/package.nix
@@ -157,6 +157,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       blackzeshi
       fab
       yechielw
+      letgamer
     ];
     mainProgram = "burpsuite";
   };
