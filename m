From: "Diorman Colmenares" <229201+diorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Enable models-dev for x86_64-darwin
Date: Sun, 25 Jan 2026 20:24:43 +0000
Message-ID: <483749.patch.9ff302f58c39@nixpkgs.nixlore.dev>
In-Reply-To: <483749@nixpkgs.nixlore.dev>
References: <483749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483749/commits/9ff302f58c39cfa3599b591e00ac43ce8c8de0c1
X-GitHub-Login: diorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/models-dev/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/mo/models-dev/package.nix b/pkgs/by-name/mo/models-dev/package.nix
index c65edb9aa8c0..d45ad3e6991e 100644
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
