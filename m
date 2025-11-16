From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/tests/ringboard: add h7x4 to maintainers
Date: Sun, 16 Nov 2025 08:22:41 +0000
Message-ID: <462163.patch.e70b0cf70270@nixpkgs.nixlore.dev>
In-Reply-To: <462163@nixpkgs.nixlore.dev>
References: <462163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462163/commits/e70b0cf70270669cf3890679726d821edabdf15e
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/ringboard.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/ringboard.nix b/nixos/tests/ringboard.nix
index a0bd26c25c51..9825a46d50d1 100644
--- a/nixos/tests/ringboard.nix
+++ b/nixos/tests/ringboard.nix
@@ -6,7 +6,7 @@
 }:
 {
   name = "ringboard";
-  meta = { inherit (pkgs.ringboard.meta) maintainers; };
+  meta.maintainers = pkgs.ringboard.meta.maintainers ++ (with lib.maintainers; [ h7x4 ]);
 
   nodes.machine = {
     imports = [
