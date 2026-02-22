From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] keepass-charactercopy: set pname and version
Date: Sun, 22 Feb 2026 13:46:05 +0000
Message-ID: <493032.patch.4d653ef69c49@nixpkgs.nixlore.dev>
In-Reply-To: <493032@nixpkgs.nixlore.dev>
References: <493032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493032/commits/4d653ef69c49d57657ff8cbb5d20c2a9f61e9779
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/keepass-charactercopy/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ke/keepass-charactercopy/package.nix b/pkgs/by-name/ke/keepass-charactercopy/package.nix
index e887849270bd..ff1527ed12c3 100644
--- a/pkgs/by-name/ke/keepass-charactercopy/package.nix
+++ b/pkgs/by-name/ke/keepass-charactercopy/package.nix
@@ -45,7 +45,7 @@ let
 in
 # Mono is required to compile plugin at runtime, after loading.
 buildEnv {
-  name = drv.name;
+  inherit (drv) pname version;
   paths = [
     mono
     drv
