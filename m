From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 040/100] datree: fix homepage
Date: Sun, 20 Sep 2026 03:08:52 +0000
Message-ID: <565116.patch.f393130b63df@nixpkgs.nixlore.dev>
In-Reply-To: <565116@nixpkgs.nixlore.dev>
References: <565116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565116/commits/f393130b63df40be0d8aa392492982a70666b4ad
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/datree/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/da/datree/package.nix b/pkgs/by-name/da/datree/package.nix
index ebcfebb3bb02..8cd1dfb37504 100644
--- a/pkgs/by-name/da/datree/package.nix
+++ b/pkgs/by-name/da/datree/package.nix
@@ -53,7 +53,7 @@ buildGoModule (finalAttrs: {
       webhook, or even as a kubectl plugin to run policies against Kubernetes
       objects.
     '';
-    homepage = "https://datree.io/";
+    homepage = "https://github.com/datreeio/datree";
     changelog = "https://github.com/datreeio/datree/releases/tag/${finalAttrs.version}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
