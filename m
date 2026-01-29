From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] thc-ipv6: enable parallel building
Date: Thu, 29 Jan 2026 21:46:56 +0000
Message-ID: <485149.patch.3dd9c8312643@nixpkgs.nixlore.dev>
In-Reply-To: <485149@nixpkgs.nixlore.dev>
References: <485149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485149/commits/3dd9c8312643fd46b033822bd7b72a198f79967b
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/thc-ipv6/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/th/thc-ipv6/package.nix b/pkgs/by-name/th/thc-ipv6/package.nix
index f44334bd3628..cd3daa1f7c3c 100644
--- a/pkgs/by-name/th/thc-ipv6/package.nix
+++ b/pkgs/by-name/th/thc-ipv6/package.nix
@@ -40,6 +40,8 @@ stdenv.mkDerivation rec {
     "PREFIX=$(out)"
   ];
 
+  enableParallelBuilding = true;
+
   meta = {
     description = "IPv6 attack toolkit";
     homepage = "https://github.com/vanhauser-thc/thc-ipv6";
