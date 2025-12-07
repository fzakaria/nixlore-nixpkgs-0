From: "Anton Mosich" <anton@mosich.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/calibre-web: fix typo in option description
Date: Sun, 07 Dec 2025 13:21:04 +0000
Message-ID: <468674.patch.54f2af7e064d@nixpkgs.nixlore.dev>
In-Reply-To: <468674@nixpkgs.nixlore.dev>
References: <468674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468674/commits/54f2af7e064d5164915ce5f2cd0b8f7561fd1306
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/calibre-web.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/calibre-web.nix b/nixos/modules/services/web-apps/calibre-web.nix
index 508a1ece72c0..c28c9b456b4a 100644
--- a/nixos/modules/services/web-apps/calibre-web.nix
+++ b/nixos/modules/services/web-apps/calibre-web.nix
@@ -91,7 +91,7 @@ in
           '';
         };
 
-        enableKepubify = mkEnableOption "kebup conversion support";
+        enableKepubify = mkEnableOption "kepub conversion support";
 
         enableBookUploading = mkOption {
           type = types.bool;
