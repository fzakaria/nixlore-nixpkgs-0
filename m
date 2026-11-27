From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] easyeffects: 8.3.2 -> 8.3.3
Date: Fri, 27 Nov 2026 04:05:49 +0000
Message-ID: <593959.patch.da92973a40dd@nixpkgs.nixlore.dev>
In-Reply-To: <593959@nixpkgs.nixlore.dev>
References: <593959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593959/commits/da92973a40dd91c9e8900236666a24f73e7e653a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ea/easyeffects/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ea/easyeffects/package.nix b/pkgs/by-name/ea/easyeffects/package.nix
index ff845944c218..1768a8b9f4cb 100644
--- a/pkgs/by-name/ea/easyeffects/package.nix
+++ b/pkgs/by-name/ea/easyeffects/package.nix
@@ -61,13 +61,13 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "easyeffects";
-  version = "8.3.2";
+  version = "8.3.3";
 
   src = fetchFromGitHub {
     owner = "wwmm";
     repo = "easyeffects";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-eZAvcErsjfV6s8/R1s9q8p6318hVyCFziOxRaBBVHKM=";
+    hash = "sha256-u1esWEH9kX+zqYeSqnqdh5oxqGIa2LtRvJV7FwR89Io=";
   };
 
   nativeBuildInputs = [
