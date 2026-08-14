From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] polar-bookshelf1: Mark as insecure due to EOL vendored electron v7
Date: Fri, 14 Aug 2026 19:53:48 +0000
Message-ID: <552746.patch.5c340a215c15@nixpkgs.nixlore.dev>
In-Reply-To: <552746@nixpkgs.nixlore.dev>
References: <552746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552746/commits/5c340a215c15513ca3a41e2c8f4fe41d5075c373
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Must download source. Pinned to Electron 7
---
 pkgs/by-name/po/polar-bookshelf1/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/po/polar-bookshelf1/package.nix b/pkgs/by-name/po/polar-bookshelf1/package.nix
index e67812e0de2b..eefbb9fe67dc 100644
--- a/pkgs/by-name/po/polar-bookshelf1/package.nix
+++ b/pkgs/by-name/po/polar-bookshelf1/package.nix
@@ -117,5 +117,8 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = [ lib.maintainers.dansbandit ];
     platforms = lib.platforms.linux;
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    knownVulnerabilities = [
+      "Electron version 7 is EOL"
+    ];
   };
 })
