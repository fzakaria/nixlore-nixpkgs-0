From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] supernovas: 1.5.0 -> 1.5.1
Date: Sat, 03 Jan 2026 02:57:57 +0000
Message-ID: <476483.patch.7fe038fa8789@nixpkgs.nixlore.dev>
In-Reply-To: <476483@nixpkgs.nixlore.dev>
References: <476483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476483/commits/7fe038fa8789c03722d25b737c87813596a7abb0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/supernovas/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/su/supernovas/package.nix b/pkgs/by-name/su/supernovas/package.nix
index 2fa6d8f09094..2131b42e4c9f 100644
--- a/pkgs/by-name/su/supernovas/package.nix
+++ b/pkgs/by-name/su/supernovas/package.nix
@@ -8,13 +8,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "supernovas";
-  version = "1.5.0";
+  version = "1.5.1";
 
   src = fetchFromGitHub {
     owner = "smithsonian";
     repo = "supernovas";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-hv+OdLTzGp8y1yovZF+sSXiUi7bJx+a1V2ldsAHG9ME=";
+    hash = "sha256-2M5gBtjCPdVpLU5YsUWVJoRH1YWMZ48ADHwwc3ZJRPk=";
   };
 
   nativeBuildInputs = [
