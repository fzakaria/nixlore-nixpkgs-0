From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] libipuz: Specify package categories
Date: Thu, 03 Sep 2026 21:03:19 +0000
Message-ID: <559645.patch.8fbd7d51f32d@nixpkgs.nixlore.dev>
In-Reply-To: <559645@nixpkgs.nixlore.dev>
References: <559645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559645/commits/8fbd7d51f32d12821af78e1843c4cfdadeb660fd
X-GitHub-Login: tr3foil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libipuz/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/li/libipuz/package.nix b/pkgs/by-name/li/libipuz/package.nix
index bb1991373f5f..4184ac1128c0 100644
--- a/pkgs/by-name/li/libipuz/package.nix
+++ b/pkgs/by-name/li/libipuz/package.nix
@@ -64,5 +64,11 @@ stdenv.mkDerivation (finalAttrs: {
       l0b0
     ];
     platforms = lib.platforms.unix;
+    categories = with lib.categories; [
+      game.puzzle
+      implementedIn.c
+      role.sharedLib
+      worksWith.file
+    ];
   };
 })
