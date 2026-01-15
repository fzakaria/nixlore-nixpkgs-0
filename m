From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dnsmasq: 2.91 -> 2.92
Date: Thu, 15 Jan 2026 06:38:51 +0000
Message-ID: <480262.patch.a9db26fbcdc5@nixpkgs.nixlore.dev>
In-Reply-To: <480262@nixpkgs.nixlore.dev>
References: <480262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480262/commits/a9db26fbcdc57673813b2ce704f1b7fb95fdaa74
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://thekelleys.org.uk/dnsmasq/CHANGELOG
---
 pkgs/by-name/dn/dnsmasq/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dn/dnsmasq/package.nix b/pkgs/by-name/dn/dnsmasq/package.nix
index b27c574d7036..588a36e43dae 100644
--- a/pkgs/by-name/dn/dnsmasq/package.nix
+++ b/pkgs/by-name/dn/dnsmasq/package.nix
@@ -30,11 +30,11 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "dnsmasq";
-  version = "2.91";
+  version = "2.92";
 
   src = fetchurl {
     url = "https://www.thekelleys.org.uk/dnsmasq/${pname}-${version}.tar.xz";
-    hash = "sha256-9iJoKEizNnetsratCCZGGKKuCgHaSGqT/YzZEYaz0VM=";
+    hash = "sha256-S/UMLBAY+fvCYDffUbkOzqDLc9RhYoRnY7kt8NbDpFg=";
   };
 
   postPatch = lib.optionalString stdenv.hostPlatform.isLinux ''
