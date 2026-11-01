From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zsign: 1.1.2 -> 1.1.3
Date: Sun, 01 Nov 2026 03:30:09 +0000
Message-ID: <581633.patch.034a8b2159f9@nixpkgs.nixlore.dev>
In-Reply-To: <581633@nixpkgs.nixlore.dev>
References: <581633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581633/commits/034a8b2159f9b71835aa967087b91a29d2207ea4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zs/zsign/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/zs/zsign/package.nix b/pkgs/by-name/zs/zsign/package.nix
index 9fe736d5dcc3..185a7aac22ab 100644
--- a/pkgs/by-name/zs/zsign/package.nix
+++ b/pkgs/by-name/zs/zsign/package.nix
@@ -14,13 +14,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "zsign";
-  version = "1.1.2";
+  version = "1.1.3";
 
   src = fetchFromGitHub {
     owner = "zhlynn";
     repo = "zsign";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fNzokGAt3wIXS5ak71yNAsy55NpMOttU5ptXPeQOV3w=";
+    hash = "sha256-G+VyhhY+nIcxi/TIha1Xu8MKgQGLxkqLQncKWCVS7uM=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/build/${platformName}";
