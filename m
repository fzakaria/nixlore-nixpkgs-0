From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] keepass-qrcodeview: set pname and version
Date: Sun, 22 Feb 2026 13:46:11 +0000
Message-ID: <493032.patch.37683f997607@nixpkgs.nixlore.dev>
In-Reply-To: <493032@nixpkgs.nixlore.dev>
References: <493032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493032/commits/37683f99760726621bc358bee1cc998aa5ce6798
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/keepass-qrcodeview/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ke/keepass-qrcodeview/package.nix b/pkgs/by-name/ke/keepass-qrcodeview/package.nix
index 2b5a55d20a0c..3eb665fd9416 100644
--- a/pkgs/by-name/ke/keepass-qrcodeview/package.nix
+++ b/pkgs/by-name/ke/keepass-qrcodeview/package.nix
@@ -43,7 +43,7 @@ let
 in
 # Mono is required to compile plugin at runtime, after loading.
 buildEnv {
-  name = drv.name;
+  inherit (drv) pname version;
   paths = [
     mono
     drv
