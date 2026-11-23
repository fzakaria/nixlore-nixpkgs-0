From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pumpkin: 0.2.0+26.3-26.51 -> 0.2.2+26.3-26.60
Date: Mon, 23 Nov 2026 03:48:49 +0000
Message-ID: <591956.patch.6b467a2816b7@nixpkgs.nixlore.dev>
In-Reply-To: <591956@nixpkgs.nixlore.dev>
References: <591956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591956/commits/6b467a2816b7209e1758849e59e5b99e1b6287f8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pu/pumpkin/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pu/pumpkin/package.nix b/pkgs/by-name/pu/pumpkin/package.nix
index c31ce6edc9f4..44a3bf025ec3 100644
--- a/pkgs/by-name/pu/pumpkin/package.nix
+++ b/pkgs/by-name/pu/pumpkin/package.nix
@@ -10,7 +10,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "pumpkin";
-  version = "0.2.0+26.3-26.51";
+  version = "0.2.2+26.3-26.60";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
