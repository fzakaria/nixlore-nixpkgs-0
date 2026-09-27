From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] fribidi: add maintainer tmarkus
Date: Sun, 27 Sep 2026 09:17:44 +0000
Message-ID: <567387.patch.0a494bb70113@nixpkgs.nixlore.dev>
In-Reply-To: <567387@nixpkgs.nixlore.dev>
References: <567387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567387/commits/0a494bb70113fb14c6096ad680d8d0d7cbc4ff3c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5c51fed8c5123fb774009b429b7c11e41f9de8ad)
---
 pkgs/by-name/fr/fribidi/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fr/fribidi/package.nix b/pkgs/by-name/fr/fribidi/package.nix
index ebf1a65970c7..2e751e25a0fa 100644
--- a/pkgs/by-name/fr/fribidi/package.nix
+++ b/pkgs/by-name/fr/fribidi/package.nix
@@ -73,5 +73,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.lgpl21;
     platforms = lib.platforms.unix;
     pkgConfigModules = [ "fribidi" ];
+    maintainers = with lib.maintainers; [ tmarkus ];
   };
 })
