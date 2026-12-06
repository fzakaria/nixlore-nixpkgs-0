From: "Nyan" <graphical.target@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] numworks-epsilon: enable parallel building
Date: Sun, 06 Dec 2026 19:10:03 +0000
Message-ID: <598420.patch.da929a9e15f2@nixpkgs.nixlore.dev>
In-Reply-To: <598420@nixpkgs.nixlore.dev>
References: <598420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598420/commits/da929a9e15f2a1689cb9735fb0ed890edc422312
X-GitHub-Login: NyanCatForEver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/numworks-epsilon/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/nu/numworks-epsilon/package.nix b/pkgs/by-name/nu/numworks-epsilon/package.nix
index 8c1069ca785c..956178faab33 100644
--- a/pkgs/by-name/nu/numworks-epsilon/package.nix
+++ b/pkgs/by-name/nu/numworks-epsilon/package.nix
@@ -46,6 +46,8 @@ stdenv.mkDerivation rec {
     "PLATFORM=simulator"
   ];
 
+  enableParallelBuilding = true;
+
   installPhase = ''
     runHook preInstall
 
