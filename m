From: "Sarun Intaralawan" <sarunint@sarunint.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] rquickshare: add sarunint as maintainer
Date: Thu, 05 Mar 2026 11:18:59 +0000
Message-ID: <496859.patch.6c545663d368@nixpkgs.nixlore.dev>
In-Reply-To: <496859@nixpkgs.nixlore.dev>
References: <496859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496859/commits/6c545663d368f1d34832c044df9d9717297a3b61
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a1a8146137f628c8fa4b720baeeb349443b1cfb8)
---
 pkgs/by-name/rq/rquickshare/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/rq/rquickshare/package.nix b/pkgs/by-name/rq/rquickshare/package.nix
index d50a3efde24c..1b929c13e805 100644
--- a/pkgs/by-name/rq/rquickshare/package.nix
+++ b/pkgs/by-name/rq/rquickshare/package.nix
@@ -98,6 +98,7 @@ rustPlatform.buildRustPackage rec {
     maintainers = with lib.maintainers; [
       perchun
       luftmensch-luftmensch
+      sarunint
     ];
   };
 }
