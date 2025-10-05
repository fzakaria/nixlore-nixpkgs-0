From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] oneDNN_2: change maintainers to rocm team
Date: Sun, 05 Oct 2025 22:31:53 +0000
Message-ID: <448964.patch.b953aba1b394@nixpkgs.nixlore.dev>
In-Reply-To: <448964@nixpkgs.nixlore.dev>
References: <448964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448964/commits/b953aba1b394e6ff7b31c06b296734c2a1bd6324
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/on/oneDNN_2/package.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/on/oneDNN_2/package.nix b/pkgs/by-name/on/oneDNN_2/package.nix
index 5bd3c88a75ea..55b27d281eb6 100644
--- a/pkgs/by-name/on/oneDNN_2/package.nix
+++ b/pkgs/by-name/on/oneDNN_2/package.nix
@@ -44,10 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "oneAPI Deep Neural Network Library (oneDNN)";
     homepage = "https://01.org/oneDNN";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [
-      alexarice
-      bhipple
-    ];
+    teams = [ lib.teams.rocm ];
     platforms = lib.platforms.all;
   };
 })
