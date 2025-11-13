From: "Schahin Rouhanizadeh" <schahin@rouhanizadeh.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flyctl: fix 0.3.209 source hash
Date: Thu, 13 Nov 2025 09:42:59 +0000
Message-ID: <461191.patch.276313e7903e@nixpkgs.nixlore.dev>
In-Reply-To: <461191@nixpkgs.nixlore.dev>
References: <461191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461191/commits/276313e7903ee5d1ef009a67720dd5ae704880f7
X-GitHub-Login: SchahinRohani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flyctl/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fl/flyctl/package.nix b/pkgs/by-name/fl/flyctl/package.nix
index 4f6a45b2b426..4f2e9b5b1446 100644
--- a/pkgs/by-name/fl/flyctl/package.nix
+++ b/pkgs/by-name/fl/flyctl/package.nix
@@ -18,7 +18,7 @@ buildGoModule rec {
     repo = "flyctl";
     rev = "v${version}";
     leaveDotGit = true;
-    hash = "sha256-D1MSlg6oFmdyiEaq10DUwzADzleilFIQ22oQd8LGfRk=";
+    hash = "sha256-hzKKCwGTaz1MFQ1+F9piNBnaEDZJwJqoerR1c/uzSsQ=";
   };
 
   proxyVendor = true;
