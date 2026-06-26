From: "azahi" <azat@bahawi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] seaweedfs: mark broken on darwin
Date: Fri, 26 Jun 2026 12:32:35 +0000
Message-ID: <535625.patch.fc5e9f5938ff@nixpkgs.nixlore.dev>
In-Reply-To: <535625@nixpkgs.nixlore.dev>
References: <535625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535625/commits/fc5e9f5938ffb433b6c00b31ba07bdb66af34465
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 47abd35dc166252f93762c4443513e461609ae24)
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
