From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/21] ferretdb: fix homepage
Date: Sat, 26 Sep 2026 10:25:10 +0000
Message-ID: <567137.patch.d5e9ed439f51@nixpkgs.nixlore.dev>
In-Reply-To: <567137@nixpkgs.nixlore.dev>
References: <567137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567137/commits/d5e9ed439f51bbdf65101477ca3798b6c5006f88
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fe/ferretdb/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fe/ferretdb/package.nix b/pkgs/by-name/fe/ferretdb/package.nix
index 8bb295bcdb0c..305090f3e964 100644
--- a/pkgs/by-name/fe/ferretdb/package.nix
+++ b/pkgs/by-name/fe/ferretdb/package.nix
@@ -41,7 +41,7 @@ buildGoModule (finalAttrs: {
     description = "Truly Open Source MongoDB alternative";
     mainProgram = "ferretdb";
     changelog = "https://github.com/FerretDB/FerretDB/releases/tag/v${finalAttrs.version}";
-    homepage = "https://www.ferretdb.com/";
+    homepage = "https://github.com/FerretDB/FerretDB";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       noisersup
