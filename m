From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nsncd: 1.5.2 -> .1.5.2
Date: Sun, 10 May 2026 19:45:57 +0000
Message-ID: <518824.patch.5601bcde16ff@nixpkgs.nixlore.dev>
In-Reply-To: <518824@nixpkgs.nixlore.dev>
References: <518824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518824/commits/5601bcde16ff1b0ebc675d99397d3ba17a049c14
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ns/nsncd/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ns/nsncd/package.nix b/pkgs/by-name/ns/nsncd/package.nix
index 76a044ea6c39..c182989a9e3a 100644
--- a/pkgs/by-name/ns/nsncd/package.nix
+++ b/pkgs/by-name/ns/nsncd/package.nix
@@ -8,7 +8,7 @@
 }:
 
 let
-  version = "1.5.2";
+  version = ".1.5.2";
 in
 
 rustPlatform.buildRustPackage {
