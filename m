From: "yvnth" <yashupress@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plemoljp: add yvnth as maintainer
Date: Wed, 14 Oct 2026 17:48:01 +0000
Message-ID: <574080.patch.43f0471b5b47@nixpkgs.nixlore.dev>
In-Reply-To: <574080@nixpkgs.nixlore.dev>
References: <574080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574080/commits/43f0471b5b47c7421251851d1d4784e8e8033c15
X-GitHub-Login: yvnth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plemoljp/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pl/plemoljp/package.nix b/pkgs/by-name/pl/plemoljp/package.nix
index a6ac509dbe1b..a1c5a6108378 100644
--- a/pkgs/by-name/pl/plemoljp/package.nix
+++ b/pkgs/by-name/pl/plemoljp/package.nix
@@ -46,6 +46,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     homepage = "https://github.com/yuru7/PlemolJP";
     license = lib.licenses.ofl;
     platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ kachick ];
+    maintainers = with lib.maintainers; [
+      kachick
+      yvnth
+    ];
   };
 })
