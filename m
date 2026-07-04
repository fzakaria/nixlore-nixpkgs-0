From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/18] zotero: update reference from firefox-esr-140 to firefox-esr
Date: Sat, 04 Jul 2026 23:45:02 +0000
Message-ID: <538533.patch.d6cc2aed270c@nixpkgs.nixlore.dev>
In-Reply-To: <538533@nixpkgs.nixlore.dev>
References: <538533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538533/commits/d6cc2aed270ce9cbe22b399473b497f4aa9bf5f8
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zo/zotero/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/zo/zotero/package.nix b/pkgs/by-name/zo/zotero/package.nix
index 4399cd3e1f58..51070cad91dc 100644
--- a/pkgs/by-name/zo/zotero/package.nix
+++ b/pkgs/by-name/zo/zotero/package.nix
@@ -12,7 +12,7 @@
   xz,
   gawk,
   rsync,
-  firefox-esr-140-unwrapped,
+  firefox-esr-unwrapped,
   makeDesktopItem,
   copyDesktopItems,
   libGL,
