From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zpaqfranz: 66.1 -> 66.2
Date: Sat, 14 Feb 2026 19:46:13 +0000
Message-ID: <490485.patch.741fa981f362@nixpkgs.nixlore.dev>
In-Reply-To: <490485@nixpkgs.nixlore.dev>
References: <490485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490485/commits/741fa981f362a36ad2ffd7f63f8048ec3dec4068
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zp/zpaqfranz/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/zp/zpaqfranz/package.nix b/pkgs/by-name/zp/zpaqfranz/package.nix
index e9d323733fbe..e357a50dc048 100644
--- a/pkgs/by-name/zp/zpaqfranz/package.nix
+++ b/pkgs/by-name/zp/zpaqfranz/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "zpaqfranz";
-  version = "66.1";
+  version = "66.2";
 
   src = fetchFromGitHub {
     owner = "fcorbelli";
     repo = "zpaqfranz";
     tag = finalAttrs.version;
-    hash = "sha256-fD4xECiJokB6cP9gcooV8sC2vBpsd3kjyomrOtaUcww=";
+    hash = "sha256-pUkCWouTqF6Ayrd+9AV8w2jJa1NcfqflzW7NjojGRy4=";
   };
 
   nativeBuildInputs = [
