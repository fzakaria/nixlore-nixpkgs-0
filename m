From: "minosimo" <github@oddlypresent.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wiki-js: add minosimo as maintainer
Date: Wed, 28 Oct 2026 14:07:05 +0000
Message-ID: <580070.patch.b80ac3170d0f@nixpkgs.nixlore.dev>
In-Reply-To: <580070@nixpkgs.nixlore.dev>
References: <580070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580070/commits/b80ac3170d0fde6bc23b11331ea3b389d4a9b0aa
X-GitHub-Login: minosimo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wiki-js/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/wi/wiki-js/package.nix b/pkgs/by-name/wi/wiki-js/package.nix
index ad27320167d0..266d05923890 100644
--- a/pkgs/by-name/wi/wiki-js/package.nix
+++ b/pkgs/by-name/wi/wiki-js/package.nix
@@ -44,6 +44,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://js.wiki/";
     description = "Modern and powerful wiki app built on Node.js";
     license = lib.licenses.agpl3Only;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ minosimo ];
   };
 })
