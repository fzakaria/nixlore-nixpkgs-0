From: "Cryolitia PukNgae" <Cryolitia@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] utterly-nord-plasma: add qsvg to propagatedBuildInputs
Date: Sun, 24 May 2026 08:57:45 +0000
Message-ID: <523571.patch.4b54aa4ad3ff@nixpkgs.nixlore.dev>
In-Reply-To: <523571@nixpkgs.nixlore.dev>
References: <523571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523571/commits/4b54aa4ad3ff5e3630e82e055b1708744df5745f
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ut/utterly-nord-plasma/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ut/utterly-nord-plasma/package.nix b/pkgs/by-name/ut/utterly-nord-plasma/package.nix
index 7a1755fe99fe..d08902fe2ece 100644
--- a/pkgs/by-name/ut/utterly-nord-plasma/package.nix
+++ b/pkgs/by-name/ut/utterly-nord-plasma/package.nix
@@ -25,6 +25,7 @@ stdenv.mkDerivation {
     libplasma.out
     plasma5support.out
     plasma-workspace.out
+    ksvg.out
   ];
 
   installPhase = ''
