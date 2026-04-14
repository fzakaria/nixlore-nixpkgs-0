From: "Marcel" <me@m4rc3l.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bookstack: fix vendorHash
Date: Tue, 14 Apr 2026 10:07:04 +0000
Message-ID: <509880.patch.298578caf72a@nixpkgs.nixlore.dev>
In-Reply-To: <509880@nixpkgs.nixlore.dev>
References: <509880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509880/commits/298578caf72a9318af2ac15415b31fa9b4af0050
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: unstable changed its php infrastructure, so
the hash needs to be updated for stable
---
 pkgs/by-name/bo/bookstack/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/bo/bookstack/package.nix b/pkgs/by-name/bo/bookstack/package.nix
index 248976e703f3..cc9b29a76587 100644
--- a/pkgs/by-name/bo/bookstack/package.nix
+++ b/pkgs/by-name/bo/bookstack/package.nix
@@ -17,7 +17,7 @@ php83.buildComposerProject2 (finalAttrs: {
     hash = "sha256-IP1IffCDPPudtgwIv3gqPud9p7WjGbXrLlnoAZ56Gu8=";
   };
 
-  vendorHash = "sha256-Q7Qz/LwycyKjDuD6vBQY6z7CcT4H/i+9KaC13CgS6Fc=";
+  vendorHash = "sha256-zX8ej9p5+rgze7SkGELBf2QJy+402ckkQBBtHUsowog=";
 
   passthru = {
     phpPackage = php83;
