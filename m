From: "Shawn8901" <shawn8901@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "victorialogs: explicitly disable CGO"
Date: Sun, 04 Oct 2026 20:56:07 +0000
Message-ID: <570285.patch.f35004b34c9d@nixpkgs.nixlore.dev>
In-Reply-To: <570285@nixpkgs.nixlore.dev>
References: <570285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570285/commits/f35004b34c9d6f51df72623b5d9ffbd7d06d913d
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit c61ec47ad1e1fd8e4d2bafe473b5aebb19a94f86.
---
 pkgs/by-name/vi/victorialogs/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/vi/victorialogs/package.nix b/pkgs/by-name/vi/victorialogs/package.nix
index 37f6828b9244..317c89d7aa8f 100644
--- a/pkgs/by-name/vi/victorialogs/package.nix
+++ b/pkgs/by-name/vi/victorialogs/package.nix
@@ -20,7 +20,6 @@ buildGo127Module (finalAttrs: {
   };
 
   vendorHash = null;
-  env.CGO_ENABLED = 0;
 
   subPackages =
     lib.optionals withServer [
