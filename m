From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] Revert "librewolf-bin: mark with `knownVulnerabilities` due to lack of maintenance in nixpkgs"
Date: Wed, 31 Dec 2025 12:13:09 +0000
Message-ID: <475582.patch.d1ddfbd5d5f2@nixpkgs.nixlore.dev>
In-Reply-To: <475582@nixpkgs.nixlore.dev>
References: <475582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475582/commits/d1ddfbd5d5f230f9b9b440e4e8de55d2e5046179
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 1c009d547d610979da59d10a93dbad485942c87f.
---
 pkgs/by-name/li/librewolf-bin-unwrapped/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/li/librewolf-bin-unwrapped/package.nix b/pkgs/by-name/li/librewolf-bin-unwrapped/package.nix
index 03ce92adf84a..1bd8a3242013 100644
--- a/pkgs/by-name/li/librewolf-bin-unwrapped/package.nix
+++ b/pkgs/by-name/li/librewolf-bin-unwrapped/package.nix
@@ -113,8 +113,5 @@ stdenv.mkDerivation {
     mainProgram = "librewolf";
     hydraPlatforms = [ ];
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    knownVulnerabilities = [
-      "librewolf-bin lacks maintenance in nixpkgs, consider using an alternative"
-    ];
   };
 }
