From: "Heinz Deinhart" <heinz@nix.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ddnet: 19.5 -> 19.6
Date: Sun, 14 Dec 2025 16:07:25 +0000
Message-ID: <470778.patch.6fb563c61f9b@nixpkgs.nixlore.dev>
In-Reply-To: <470778@nixpkgs.nixlore.dev>
References: <470778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470778/commits/6fb563c61f9b772e7dbf21b894936fffe35b656d
X-GitHub-Login: atemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://ddnet.org/downloads/#19.6
https://github.com/ddnet/ddnet/compare/19.5...19.6
---
 pkgs/by-name/dd/ddnet/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dd/ddnet/package.nix b/pkgs/by-name/dd/ddnet/package.nix
index a718b1c19582..faec95dc4e5d 100644
--- a/pkgs/by-name/dd/ddnet/package.nix
+++ b/pkgs/by-name/dd/ddnet/package.nix
@@ -32,13 +32,13 @@
 
 stdenv.mkDerivation rec {
   pname = "ddnet";
-  version = "19.5";
+  version = "19.6";
 
   src = fetchFromGitHub {
     owner = "ddnet";
     repo = "ddnet";
     tag = version;
-    hash = "sha256-L9n6jvI9rzrBp8yzKQPZRBSbT5/ZnEm6eLW6qMA+sy0=";
+    hash = "sha256-U0Yd3Xus0hsBpbXUsEC7EyoMtmsOXZJT4c3cFai918g=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
