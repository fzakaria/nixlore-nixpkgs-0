From: "Justin Chen" <42143810+StarryReverie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] hdapsd: add starryreverie as maintainer
Date: Wed, 07 Jan 2026 16:09:22 +0000
Message-ID: <477787.patch.e150210dbb87@nixpkgs.nixlore.dev>
In-Reply-To: <477787@nixpkgs.nixlore.dev>
References: <477787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477787/commits/e150210dbb87132c61e6e43a75504ee23bee7ae0
X-GitHub-Login: StarryReverie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hd/hdapsd/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/hd/hdapsd/package.nix b/pkgs/by-name/hd/hdapsd/package.nix
index cdb1b183158d..0740bf40d942 100644
--- a/pkgs/by-name/hd/hdapsd/package.nix
+++ b/pkgs/by-name/hd/hdapsd/package.nix
@@ -32,5 +32,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "http://hdaps.sf.net/";
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ starryreverie ];
   };
 })
