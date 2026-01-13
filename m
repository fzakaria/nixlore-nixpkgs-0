From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] aalib: Remove stale comment about missing fuloong2f support
Date: Tue, 13 Jan 2026 22:25:19 +0000
Message-ID: <479843.patch.30fecbafb9b7@nixpkgs.nixlore.dev>
In-Reply-To: <479843@nixpkgs.nixlore.dev>
References: <479843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479843/commits/30fecbafb9b71842fdb14799b0f344b78ce7575f
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Comment from 2010.
---
 pkgs/by-name/aa/aalib/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/aa/aalib/package.nix b/pkgs/by-name/aa/aalib/package.nix
index d8ad50c8275e..60787587f74e 100644
--- a/pkgs/by-name/aa/aalib/package.nix
+++ b/pkgs/by-name/aa/aalib/package.nix
@@ -31,7 +31,6 @@ stdenv.mkDerivation rec {
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [ ./darwin.patch ];
 
-  # The fuloong2f is not supported by aalib still
   preConfigure =
     # The configure script does the correct thing when 'system' is already set
     # Export it explicitly in case __structuredAttrs is true.
