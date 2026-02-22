From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] keepass-keepasshttp: set pname and version
Date: Sun, 22 Feb 2026 13:46:07 +0000
Message-ID: <493032.patch.4f3c29ae3c7d@nixpkgs.nixlore.dev>
In-Reply-To: <493032@nixpkgs.nixlore.dev>
References: <493032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493032/commits/4f3c29ae3c7d705422c8c9ca13e28a7fb0bc1c3c
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/keepass-keepasshttp/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ke/keepass-keepasshttp/package.nix b/pkgs/by-name/ke/keepass-keepasshttp/package.nix
index e63a771b8cfc..002f5f81729d 100644
--- a/pkgs/by-name/ke/keepass-keepasshttp/package.nix
+++ b/pkgs/by-name/ke/keepass-keepasshttp/package.nix
@@ -38,7 +38,7 @@ let
 in
 # Mono is required to compile plugin at runtime, after loading.
 buildEnv {
-  name = drv.name;
+  inherit (drv) pname version;
   paths = [
     mono
     drv
