From: "Sarun Intaralawan" <sarunint@sarunint.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rquickshare: add sarunint as maintainer
Date: Sat, 06 Dec 2025 17:46:59 +0000
Message-ID: <468481.patch.a1a8146137f6@nixpkgs.nixlore.dev>
In-Reply-To: <468481@nixpkgs.nixlore.dev>
References: <468481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468481/commits/a1a8146137f628c8fa4b720baeeb349443b1cfb8
X-GitHub-Login: sarunint
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rq/rquickshare/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/rq/rquickshare/package.nix b/pkgs/by-name/rq/rquickshare/package.nix
index 822c245d1be7..975016cf7a14 100644
--- a/pkgs/by-name/rq/rquickshare/package.nix
+++ b/pkgs/by-name/rq/rquickshare/package.nix
@@ -94,6 +94,7 @@ rustPlatform.buildRustPackage rec {
     maintainers = with lib.maintainers; [
       perchun
       luftmensch-luftmensch
+      sarunint
     ];
   };
 }
