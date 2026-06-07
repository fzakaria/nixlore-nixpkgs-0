From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] memtailor: 1.3 -> 1.4
Date: Sun, 07 Jun 2026 13:53:41 +0000
Message-ID: <529140.patch.ff2473e2f439@nixpkgs.nixlore.dev>
In-Reply-To: <529140@nixpkgs.nixlore.dev>
References: <529140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529140/commits/ff2473e2f439e8645631844af9eb5c498a1689fb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/memtailor/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/me/memtailor/package.nix b/pkgs/by-name/me/memtailor/package.nix
index 85b816aab55a..a70d33ecf38d 100644
--- a/pkgs/by-name/me/memtailor/package.nix
+++ b/pkgs/by-name/me/memtailor/package.nix
@@ -8,13 +8,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "memtailor";
-  version = "1.3";
+  version = "1.4";
 
   src = fetchFromGitHub {
     owner = "Macaulay2";
     repo = "memtailor";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-x6z/BzU78od21l72ZAnX37UHHdyMHfJ6cjwJwNYOIcY=";
+    hash = "sha256-cpM/oa4GAKDxs6yrxHngpvam18cGA2u9Ftvd2WW4vdI=";
   };
 
   nativeBuildInputs = [
