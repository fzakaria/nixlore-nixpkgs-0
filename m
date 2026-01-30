From: "Thierry Delafontaine" <delafthi@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] models-dev: enable build on `x86_64-darwin`
Date: Fri, 30 Jan 2026 15:31:40 +0000
Message-ID: <485371.patch.b0c204544474@nixpkgs.nixlore.dev>
In-Reply-To: <485371@nixpkgs.nixlore.dev>
References: <485371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485371/commits/b0c2045444743238ad3d3b532a243e78b7d0c0c3
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the update to bun v1.3.7 the build on `x86_64-darwin` succeeds again.
---
 pkgs/by-name/mo/models-dev/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/mo/models-dev/package.nix b/pkgs/by-name/mo/models-dev/package.nix
index f7cd8e8b3a42..c8e822816436 100644
--- a/pkgs/by-name/mo/models-dev/package.nix
+++ b/pkgs/by-name/mo/models-dev/package.nix
@@ -113,9 +113,5 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     license = lib.licenses.mit;
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ delafthi ];
-    badPlatforms = [
-      # error: Invalid DNS result order
-      "x86_64-darwin"
-    ];
   };
 })
