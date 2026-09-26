From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/21] datree: fix homepage
Date: Sat, 26 Sep 2026 10:25:07 +0000
Message-ID: <567137.patch.4d55faa29bf4@nixpkgs.nixlore.dev>
In-Reply-To: <567137@nixpkgs.nixlore.dev>
References: <567137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567137/commits/4d55faa29bf4d641be4b43937dfc4f70db6b070b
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
