From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dorion: mark as broken
Date: Fri, 13 Feb 2026 04:00:53 +0000
Message-ID: <490001.patch.3959013d7b8f@nixpkgs.nixlore.dev>
In-Reply-To: <490001@nixpkgs.nixlore.dev>
References: <490001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490001/commits/3959013d7b8f94ab4a87968ef8d232e638268009
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dorion/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/do/dorion/package.nix b/pkgs/by-name/do/dorion/package.nix
index d5e9543f1a2a..6858bbcdb9da 100644
--- a/pkgs/by-name/do/dorion/package.nix
+++ b/pkgs/by-name/do/dorion/package.nix
@@ -188,5 +188,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
       lib.sourceTypes.binaryBytecode # actually, minified JS
       lib.sourceTypes.fromSource
     ];
+    broken = true;
   };
 })
