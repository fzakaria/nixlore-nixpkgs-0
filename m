From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libreswan: 5.4.1 -> 5.4.2
Date: Tue, 17 Nov 2026 13:13:26 +0000
Message-ID: <589508.patch.79821d3f92d5@nixpkgs.nixlore.dev>
In-Reply-To: <589508@nixpkgs.nixlore.dev>
References: <589508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589508/commits/79821d3f92d5d9f62af099f675c041b9e1d54f72
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libreswan/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libreswan/package.nix b/pkgs/by-name/li/libreswan/package.nix
index 00f4b9d4a074..391991920c23 100644
--- a/pkgs/by-name/li/libreswan/package.nix
+++ b/pkgs/by-name/li/libreswan/package.nix
@@ -51,11 +51,11 @@ in
 
 stdenv.mkDerivation rec {
   pname = "libreswan";
-  version = "5.4.1";
+  version = "5.4.2";
 
   src = fetchurl {
     url = "https://download.libreswan.org/libreswan-${version}.tar.gz";
-    hash = "sha256-ew+Qyag7OtlrQw2FSVB062JlmQJMlzeJwbC2z/Ay7hA=";
+    hash = "sha256-hmCMFhl0bfrdt1RXNy5r2c/XEzRZJhPu/BQKvuV5oZ0=";
   };
 
   strictDeps = true;
