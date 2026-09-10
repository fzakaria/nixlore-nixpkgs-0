From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixpkgs-manual: add license
Date: Thu, 10 Sep 2026 23:00:08 +0000
Message-ID: <562014.patch.059d8dda4cad@nixpkgs.nixlore.dev>
In-Reply-To: <562014@nixpkgs.nixlore.dev>
References: <562014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562014/commits/059d8dda4cadb5574dc73da15257d3e28a6a91e9
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/doc-support/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/doc/doc-support/package.nix b/doc/doc-support/package.nix
index 7a0993cfcea5..0c9c5c6b8807 100644
--- a/doc/doc-support/package.nix
+++ b/doc/doc-support/package.nix
@@ -176,5 +176,7 @@ stdenvNoCC.mkDerivation (
         manpage-urls = callPackage ../tests/manpage-urls.nix { };
       };
     };
+
+    meta.license = lib.licenses.mit;
   }
 )
