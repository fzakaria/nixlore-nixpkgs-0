From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] navidrome-unwrapped: add meta.identifiers.cpeParts
Date: Tue, 27 Oct 2026 14:29:41 +0000
Message-ID: <579674.patch.525ce149cd6c@nixpkgs.nixlore.dev>
In-Reply-To: <579674@nixpkgs.nixlore.dev>
References: <579674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579674/commits/525ce149cd6ccb32baa8c0ecc33931f9eada46ef
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/navidrome-unwrapped/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/na/navidrome-unwrapped/package.nix b/pkgs/by-name/na/navidrome-unwrapped/package.nix
index 20a58ee008f4..615030acc7c8 100644
--- a/pkgs/by-name/na/navidrome-unwrapped/package.nix
+++ b/pkgs/by-name/na/navidrome-unwrapped/package.nix
@@ -120,5 +120,6 @@ buildGo127Module (finalAttrs: {
     ];
     # Broken on Darwin: sandbox-exec: pattern serialization length exceeds maximum (NixOS/nix#4119)
     broken = stdenv.hostPlatform.isDarwin;
+    identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "navidrome" finalAttrs.version;
   };
 })
