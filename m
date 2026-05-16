From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uhexen2: move env variable into env for structuredAttrs
Date: Sat, 16 May 2026 21:15:23 +0000
Message-ID: <521097.patch.d2a7ed328d81@nixpkgs.nixlore.dev>
In-Reply-To: <521097@nixpkgs.nixlore.dev>
References: <521097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521097/commits/d2a7ed328d81ddeba352133871c5005fc06b1518
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uh/uhexen2/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/uh/uhexen2/package.nix b/pkgs/by-name/uh/uhexen2/package.nix
index d12906454201..bfe2ec3750c6 100644
--- a/pkgs/by-name/uh/uhexen2/package.nix
+++ b/pkgs/by-name/uh/uhexen2/package.nix
@@ -45,7 +45,7 @@ stdenv.mkDerivation {
     )
   '';
 
-  NIX_CFLAGS_COMPILE = "-std=gnu17";
+  env.NIX_CFLAGS_COMPILE = "-std=gnu17";
 
   buildPhase = ''
     runHook preBuild
