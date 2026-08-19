From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] _4ti2: fix parallel building
Date: Wed, 19 Aug 2026 17:31:12 +0000
Message-ID: <554385.patch.dd884cf37da5@nixpkgs.nixlore.dev>
In-Reply-To: <554385@nixpkgs.nixlore.dev>
References: <554385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554385/commits/dd884cf37da54edf346425a4ebc113585fe32305
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/_4/_4ti2/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/_4/_4ti2/package.nix b/pkgs/by-name/_4/_4ti2/package.nix
index 5a5a29ddc3ba..b122337eea46 100644
--- a/pkgs/by-name/_4/_4ti2/package.nix
+++ b/pkgs/by-name/_4/_4ti2/package.nix
@@ -38,6 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   enableParallelBuilding = true;
+  enableParallelInstalling = false;
 
   installFlags = [ "install-exec" ];
 
