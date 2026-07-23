From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libhttpserver: 0.19.0 -> 2.0.1
Date: Thu, 23 Jul 2026 08:12:19 +0000
Message-ID: <544804.patch.e95f89c4a0ee@nixpkgs.nixlore.dev>
In-Reply-To: <544804@nixpkgs.nixlore.dev>
References: <544804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544804/commits/e95f89c4a0eebfe30c98c44755f7534fedbd17e2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libhttpserver/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libhttpserver/package.nix b/pkgs/by-name/li/libhttpserver/package.nix
index 87aec6bf9b2a..9b6fa0d75d98 100644
--- a/pkgs/by-name/li/libhttpserver/package.nix
+++ b/pkgs/by-name/li/libhttpserver/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libhttpserver";
-  version = "0.19.0";
+  version = "2.0.1";
 
   src = fetchFromGitHub {
     owner = "etr";
     repo = "libhttpserver";
     rev = finalAttrs.version;
-    hash = "sha256-Pc3Fvd8D4Ymp7dG9YgU58mDceOqNfhWE1JtnpVaNx/Y=";
+    hash = "sha256-OhFDG4Ppu1J3YPfyW9/3pfI0K31h49pTRHooJaZFkNo=";
   };
 
   nativeBuildInputs = [
