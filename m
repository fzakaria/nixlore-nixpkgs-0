From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rp-pppoe: change meta.homepage
Date: Sun, 15 Mar 2026 19:28:10 +0000
Message-ID: <500185.patch.27741fb31efd@nixpkgs.nixlore.dev>
In-Reply-To: <500185@nixpkgs.nixlore.dev>
References: <500185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500185/commits/27741fb31efd3562a41eeaa0532d20a8d6606ff2
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rp/rp-pppoe/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/rp/rp-pppoe/package.nix b/pkgs/by-name/rp/rp-pppoe/package.nix
index 74aa68d07526..4027f0c04b51 100644
--- a/pkgs/by-name/rp/rp-pppoe/package.nix
+++ b/pkgs/by-name/rp/rp-pppoe/package.nix
@@ -39,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Roaring Penguin Point-to-Point over Ethernet tool";
     platforms = lib.platforms.linux;
-    homepage = "https://github.com/dfskoll/rp-pppoe";
+    homepage = "https://dianne.skoll.ca/projects/rp-pppoe/";
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [ DictXiong ];
   };
