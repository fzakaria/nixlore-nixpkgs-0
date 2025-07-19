From: "poz" <poz@poz.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] flutter: add meta.mainProgram
Date: Sat, 19 Jul 2025 12:30:43 +0000
Message-ID: <426657.patch.909bb8de09ad@nixpkgs.nixlore.dev>
In-Reply-To: <426657@nixpkgs.nixlore.dev>
References: <426657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426657/commits/909bb8de09ade95df79d36363e9f01aa683546f9
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/flutter/flutter.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/flutter/flutter.nix b/pkgs/development/compilers/flutter/flutter.nix
index a7ca6e912225..143f2179495a 100644
--- a/pkgs/development/compilers/flutter/flutter.nix
+++ b/pkgs/development/compilers/flutter/flutter.nix
@@ -198,6 +198,7 @@ let
         "x86_64-darwin"
         "aarch64-darwin"
       ];
+      mainProgram = "flutter";
       maintainers = with maintainers; [
         ericdallo
       ];
