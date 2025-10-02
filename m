From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 010/100] gxplugins-lv2: mark as linux-only
Date: Thu, 02 Oct 2025 04:26:07 +0000
Message-ID: <447898.patch.5367fbeefeb9@nixpkgs.nixlore.dev>
In-Reply-To: <447898@nixpkgs.nixlore.dev>
References: <447898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447898/commits/5367fbeefeb9d7097f3a81e41a387a8ccbcd778f
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gx/gxplugins-lv2/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/gx/gxplugins-lv2/package.nix b/pkgs/by-name/gx/gxplugins-lv2/package.nix
index 7de8ecf66734..058ab19ada06 100644
--- a/pkgs/by-name/gx/gxplugins-lv2/package.nix
+++ b/pkgs/by-name/gx/gxplugins-lv2/package.nix
@@ -46,5 +46,6 @@ stdenv.mkDerivation rec {
     description = "Set of extra lv2 plugins from the guitarix project";
     maintainers = [ maintainers.magnetophon ];
     license = licenses.gpl3Plus;
+    platforms = lib.platforms.linux;
   };
 }
