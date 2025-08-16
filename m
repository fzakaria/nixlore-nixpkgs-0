From: "mivorasu" <mivorasu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] freecad: replace `rev` with `tag` in fetchFromGitHub
Date: Sat, 16 Aug 2025 22:02:24 +0000
Message-ID: <434327.patch.ec15024fc865@nixpkgs.nixlore.dev>
In-Reply-To: <434327@nixpkgs.nixlore.dev>
References: <434327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434327/commits/ec15024fc8651f9257696631ea843a192822cb9b
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7091e75f78a96fe617a1711eb9f13f4a58c439d1)
---
 pkgs/by-name/fr/freecad/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fr/freecad/package.nix b/pkgs/by-name/fr/freecad/package.nix
index e8b3cf5279e7..48dc25c531ad 100644
--- a/pkgs/by-name/fr/freecad/package.nix
+++ b/pkgs/by-name/fr/freecad/package.nix
@@ -77,7 +77,7 @@ freecad-utils.makeCustomizable (
     src = fetchFromGitHub {
       owner = "FreeCAD";
       repo = "FreeCAD";
-      rev = finalAttrs.version;
+      tag = finalAttrs.version;
       hash = "sha256-VFTNawXxu2ofjj2Frg4OfVhiMKFywBhm7lZunP85ZEQ=";
       fetchSubmodules = true;
     };
