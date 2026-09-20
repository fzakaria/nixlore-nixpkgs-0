From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 037/100] ferretdb: fix homepage
Date: Sun, 20 Sep 2026 03:08:49 +0000
Message-ID: <565116.patch.6368b818f881@nixpkgs.nixlore.dev>
In-Reply-To: <565116@nixpkgs.nixlore.dev>
References: <565116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565116/commits/6368b818f8812b30f8793a5019d449651cf85479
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
