From: "nukdokplex" <nukdokplex@nukdokplex.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 085/100] yggdrasil: fix missing meta.mainProgram
Date: Tue, 30 Dec 2025 00:33:21 +0000
Message-ID: <475186.patch.355831d2d041@nixpkgs.nixlore.dev>
In-Reply-To: <475186@nixpkgs.nixlore.dev>
References: <475186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475186/commits/355831d2d041a3bcc404b15d06a8a579508329f2
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yg/yggdrasil/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/yg/yggdrasil/package.nix b/pkgs/by-name/yg/yggdrasil/package.nix
index e0fd47e12134..d9cd97588864 100644
--- a/pkgs/by-name/yg/yggdrasil/package.nix
+++ b/pkgs/by-name/yg/yggdrasil/package.nix
@@ -38,6 +38,7 @@ buildGoModule rec {
     description = "Experiment in scalable routing as an encrypted IPv6 overlay network";
     homepage = "https://yggdrasil-network.github.io/";
     license = lib.licenses.lgpl3;
+    mainProgram = "yggdrasil";
     maintainers = with lib.maintainers; [
       gazally
       lassulus
