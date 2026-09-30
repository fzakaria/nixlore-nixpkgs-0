From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/28] bundler: specify meta.identifiers.cpeParts
Date: Wed, 30 Sep 2026 15:15:19 +0000
Message-ID: <568700.patch.1a8046dedf67@nixpkgs.nixlore.dev>
In-Reply-To: <568700@nixpkgs.nixlore.dev>
References: <568700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568700/commits/1a8046dedf67aedd781f7af6f56247801b3d13ca
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/bundler/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/bu/bundler/package.nix b/pkgs/by-name/bu/bundler/package.nix
index 584db961acd7..f07357e47216 100644
--- a/pkgs/by-name/bu/bundler/package.nix
+++ b/pkgs/by-name/bu/bundler/package.nix
@@ -41,5 +41,6 @@ buildRubyGem rec {
       guylamar2006
     ];
     mainProgram = "bundler";
+    identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "bundler" version;
   };
 }
