From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] croc: remove SuperSandro2000 from maintainers
Date: Thu, 02 Jul 2026 09:44:57 +0000
Message-ID: <537754.patch.715505d0c178@nixpkgs.nixlore.dev>
In-Reply-To: <537754@nixpkgs.nixlore.dev>
References: <537754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537754/commits/715505d0c1780ed8c725d96f0a6f739d48953e23
X-GitHub-Login: kaynetik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/croc/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/cr/croc/package.nix b/pkgs/by-name/cr/croc/package.nix
index 7e7564eacc0a..6c54f91f9708 100644
--- a/pkgs/by-name/cr/croc/package.nix
+++ b/pkgs/by-name/cr/croc/package.nix
@@ -70,7 +70,6 @@ buildGoModule (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       equirosa
-      SuperSandro2000
       ryan4yin
       kaynetik
     ];
