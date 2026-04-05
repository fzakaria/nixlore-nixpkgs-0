From: "Joshua Ferguson" <joshua.ferguson.273@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] taws: init at 1.2.1
Date: Sun, 05 Apr 2026 00:43:34 +0000
Message-ID: <506812.patch.452d0f08586a@nixpkgs.nixlore.dev>
In-Reply-To: <506812@nixpkgs.nixlore.dev>
References: <506812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506812/commits/452d0f08586ad8e6eddbc3fe3f2f07b11bb7847d
X-GitHub-Login: skewballfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/taws/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ta/taws/package.nix b/pkgs/by-name/ta/taws/package.nix
index de6fae3d2cf3..05e68b45d3e5 100644
--- a/pkgs/by-name/ta/taws/package.nix
+++ b/pkgs/by-name/ta/taws/package.nix
@@ -13,6 +13,7 @@
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
+  __structuredAttrs = true;
   pname = "taws";
   version = "1.2.1";
 
