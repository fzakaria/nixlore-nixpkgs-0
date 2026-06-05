From: "azahi" <azat@bahawi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] seaweedfs: mark broken on darwin
Date: Fri, 05 Jun 2026 11:27:10 +0000
Message-ID: <528356.patch.47abd35dc166@nixpkgs.nixlore.dev>
In-Reply-To: <528356@nixpkgs.nixlore.dev>
References: <528356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528356/commits/47abd35dc166252f93762c4443513e461609ae24
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/seaweedfs/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/se/seaweedfs/package.nix b/pkgs/by-name/se/seaweedfs/package.nix
index 927632d2748b..ee8bc2b23fd5 100644
--- a/pkgs/by-name/se/seaweedfs/package.nix
+++ b/pkgs/by-name/se/seaweedfs/package.nix
@@ -93,5 +93,6 @@ buildGoModule (finalAttrs: {
       wozeparrot
     ];
     mainProgram = "weed";
+    broken = stdenv.hostPlatform.isDarwin;
   };
 })
