From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] intune-portal: 1.2607.4-resolute -> 1.2609.5-resolute
Date: Mon, 05 Oct 2026 09:52:28 +0000
Message-ID: <570452.patch.af7f8c6a5496@nixpkgs.nixlore.dev>
In-Reply-To: <570452@nixpkgs.nixlore.dev>
References: <570452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570452/commits/af7f8c6a549673a8dc8d4d8aa0491e5b4cfc9fa4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/intune-portal/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/in/intune-portal/package.nix b/pkgs/by-name/in/intune-portal/package.nix
index 49cc6b0d9784..4fd1eef8dc37 100644
--- a/pkgs/by-name/in/intune-portal/package.nix
+++ b/pkgs/by-name/in/intune-portal/package.nix
@@ -24,11 +24,11 @@
 }:
 stdenv.mkDerivation rec {
   pname = "intune-portal";
-  version = "1.2607.4-resolute";
+  version = "1.2609.5-resolute";
 
   src = fetchurl {
     url = "https://packages.microsoft.com/ubuntu/26.04/prod/pool/main/i/intune-portal/intune-portal_${version}_amd64.deb";
-    hash = "sha256-WXgzLH7umvB75obzTGYW+EZ3eE1zxdIJNFNKcaNY04s=";
+    hash = "sha256-dFAX1MR8t17NQxR+sOpl1lYIxwnaTimnA8ZoHBrzq3Y=";
   };
 
   nativeBuildInputs = [ dpkg ];
