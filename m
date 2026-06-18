From: "azahi" <azat@bahawi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] librewolf-bin-unwrapped: unmark as vulnerable
Date: Thu, 18 Jun 2026 23:41:06 +0000
Message-ID: <533144.patch.850365fa7c16@nixpkgs.nixlore.dev>
In-Reply-To: <533144@nixpkgs.nixlore.dev>
References: <533144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533144/commits/850365fa7c1665c6ed14b57d3bd577ff990f1004
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0f43f15fcc105a60e34426f0e8da5baa8e5a00d1)
---
 pkgs/by-name/li/librewolf-bin-unwrapped/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/li/librewolf-bin-unwrapped/package.nix b/pkgs/by-name/li/librewolf-bin-unwrapped/package.nix
index 03d8a1bd21ed..618284f333df 100644
--- a/pkgs/by-name/li/librewolf-bin-unwrapped/package.nix
+++ b/pkgs/by-name/li/librewolf-bin-unwrapped/package.nix
@@ -115,8 +115,5 @@ stdenv.mkDerivation {
     mainProgram = "librewolf";
     hydraPlatforms = [ ];
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    knownVulnerabilities = [
-      "librewolf-bin lacks maintenance in nixpkgs, consider using an alternative"
-    ];
   };
 }
