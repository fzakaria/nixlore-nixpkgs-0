From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hunspell: Add meta.identifiers.cpeParts
Date: Sat, 14 Nov 2026 05:48:34 +0000
Message-ID: <587976.patch.3239c15dc96d@nixpkgs.nixlore.dev>
In-Reply-To: <587976@nixpkgs.nixlore.dev>
References: <587976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587976/commits/3239c15dc96d734824dfca381b731e67b9dbba37
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fadfcc642c81cc46de68816a7752dc358937da18)
---
 pkgs/by-name/hu/hunspell/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/hu/hunspell/package.nix b/pkgs/by-name/hu/hunspell/package.nix
index ce0e7db16a7b..a3eab63abfe4 100644
--- a/pkgs/by-name/hu/hunspell/package.nix
+++ b/pkgs/by-name/hu/hunspell/package.nix
@@ -103,6 +103,7 @@ stdenv.mkDerivation (finalAttrs: {
     ];
     mainProgram = "hunspell";
     platforms = lib.platforms.all;
+    identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "hunspell_project" finalAttrs.version;
     pkgConfigModules = [ "hunspell" ];
   };
 })
