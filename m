From: "DontEatOreo" <57304299+DontEatOreo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] breitbandmessung: add `dont{Fixup,Strip}` for darwin
Date: Sun, 03 Aug 2025 13:29:02 +0000
Message-ID: <430640.patch.ceeb66b3b896@nixpkgs.nixlore.dev>
In-Reply-To: <430640@nixpkgs.nixlore.dev>
References: <430640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430640/commits/ceeb66b3b8968eb6b0fb5ac0e3d576d7bd5db20a
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
