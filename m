From: "DontEatOreo" <57304299+DontEatOreo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] breitbandmessung: add `dont{Fixup,Strip}` for darwin
Date: Tue, 18 Nov 2025 21:56:52 +0000
Message-ID: <463007.patch.c4998ad016d7@nixpkgs.nixlore.dev>
In-Reply-To: <463007@nixpkgs.nixlore.dev>
References: <463007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463007/commits/c4998ad016d7d6a4eb3a345c27b51e69d132c88b
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ceeb66b3b8968eb6b0fb5ac0e3d576d7bd5db20a)
---
 pkgs/by-name/br/breitbandmessung/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/br/breitbandmessung/package.nix b/pkgs/by-name/br/breitbandmessung/package.nix
index b3ccb9b1ca05..f85c107c54db 100644
--- a/pkgs/by-name/br/breitbandmessung/package.nix
+++ b/pkgs/by-name/br/breitbandmessung/package.nix
@@ -64,6 +64,9 @@ let
 
         sourceRoot = "Breitbandmessung.app";
 
+        dontFixup = true;
+        dontStrip = true;
+
         installPhase = ''
           runHook preInstall
           mkdir -p $out/Applications/Breitbandmessung.app
