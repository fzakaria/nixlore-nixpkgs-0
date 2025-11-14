From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] karere: 0.9.4 -> 1.0.3
Date: Fri, 14 Nov 2025 08:26:08 +0000
Message-ID: <461500.patch.6a06bb6e42da@nixpkgs.nixlore.dev>
In-Reply-To: <461500@nixpkgs.nixlore.dev>
References: <461500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461500/commits/6a06bb6e42da0f6bcded75d46846a7e86a9ad74f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/karere/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ka/karere/package.nix b/pkgs/by-name/ka/karere/package.nix
index 1a28df71813d..22d655cdd542 100644
--- a/pkgs/by-name/ka/karere/package.nix
+++ b/pkgs/by-name/ka/karere/package.nix
@@ -19,13 +19,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "karere";
-  version = "0.9.4";
+  version = "1.0.3";
 
   src = fetchFromGitHub {
     owner = "tobagin";
     repo = "karere";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-qfBAA9PFXqU+hS9evsX8898ysE58IcZz3df4kVsnaa8=";
+    hash = "sha256-QpKKUP/Lp0nWI+h67Uc2f+4G3LG593hLB7b7IMinThI=";
   };
 
   nativeBuildInputs = [
