From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sauerbraten: set license to unfreeRedistributable
Date: Thu, 23 Apr 2026 09:41:01 +0000
Message-ID: <512729.patch.313b2c84191f@nixpkgs.nixlore.dev>
In-Reply-To: <512729@nixpkgs.nixlore.dev>
References: <512729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512729/commits/313b2c84191ff62f659f151a239a7d4005247a50
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/sauerbraten/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sa/sauerbraten/package.nix b/pkgs/by-name/sa/sauerbraten/package.nix
index b0e9336e3a88..6f9148b9ff04 100644
--- a/pkgs/by-name/sa/sauerbraten/package.nix
+++ b/pkgs/by-name/sa/sauerbraten/package.nix
@@ -92,7 +92,7 @@ stdenv.mkDerivation (finalAttrs: {
       # raskin: tested amd64-linux;
       # not setting platforms because it is 0.5+ GiB of game data
       [ ];
-    license = "freeware"; # as an aggregate - data files have different licenses code is under zlib license
+    license = lib.licenses.unfreeRedistributable; # as an aggregate - data files have different licenses code is under zlib license
     platforms = lib.platforms.linux;
   };
 })
