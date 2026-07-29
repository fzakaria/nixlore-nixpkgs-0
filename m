From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dee: fix version
Date: Wed, 29 Jul 2026 02:03:07 +0000
Message-ID: <546918.patch.87416a2cda1b@nixpkgs.nixlore.dev>
In-Reply-To: <546918@nixpkgs.nixlore.dev>
References: <546918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546918/commits/87416a2cda1bd68438d6be3123476d97ff6e77c0
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/dee/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/de/dee/package.nix b/pkgs/by-name/de/dee/package.nix
index b8c0cb1c5c59..8b48ae6c3652 100644
--- a/pkgs/by-name/de/dee/package.nix
+++ b/pkgs/by-name/de/dee/package.nix
@@ -16,7 +16,7 @@
 
 stdenv.mkDerivation {
   pname = "dee";
-  version = "unstable-2017-06-16";
+  version = "1.2.7-unstable-2017-06-16";
 
   outputs = [
     "out"
