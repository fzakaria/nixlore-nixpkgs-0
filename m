From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 046/100] mongocxx: clean up `badPlatforms`
Date: Wed, 15 Jul 2026 07:56:39 +0000
Message-ID: <542144.patch.9f9be9981785@nixpkgs.nixlore.dev>
In-Reply-To: <542144@nixpkgs.nixlore.dev>
References: <542144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542144/commits/9f9be9981785e15479efabccad55e2ae847ae348
X-GitHub-Login: Munksgaard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mongocxx/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/mo/mongocxx/package.nix b/pkgs/by-name/mo/mongocxx/package.nix
index 2b8177ca41b2..1e7a68ee21ba 100644
--- a/pkgs/by-name/mo/mongocxx/package.nix
+++ b/pkgs/by-name/mo/mongocxx/package.nix
@@ -59,6 +59,5 @@ stdenv.mkDerivation (finalAttrs: {
       "libbsoncxx"
     ];
     platforms = lib.platforms.all;
-    badPlatforms = [ ]; # needs sdk >= 10.14
   };
 })
