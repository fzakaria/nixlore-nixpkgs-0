From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zsign: 1.1.1 -> 1.1.2
Date: Thu, 27 Aug 2026 23:31:58 +0000
Message-ID: <557201.patch.020ab629c7dd@nixpkgs.nixlore.dev>
In-Reply-To: <557201@nixpkgs.nixlore.dev>
References: <557201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557201/commits/020ab629c7dd5399783de86440df745b62530923
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zs/zsign/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/zs/zsign/package.nix b/pkgs/by-name/zs/zsign/package.nix
index fb982f4fdd54..9fe736d5dcc3 100644
--- a/pkgs/by-name/zs/zsign/package.nix
+++ b/pkgs/by-name/zs/zsign/package.nix
@@ -14,13 +14,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "zsign";
-  version = "1.1.1";
+  version = "1.1.2";
 
   src = fetchFromGitHub {
     owner = "zhlynn";
     repo = "zsign";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-PU/LhtTkRZobb4Chdms8/FBjPyHve4EZ7W5iHaWKwm8=";
+    hash = "sha256-fNzokGAt3wIXS5ak71yNAsy55NpMOttU5ptXPeQOV3w=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/build/${platformName}";
