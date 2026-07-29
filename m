From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ctx: fix version
Date: Wed, 29 Jul 2026 00:42:15 +0000
Message-ID: <546892.patch.f2b17e069fa7@nixpkgs.nixlore.dev>
In-Reply-To: <546892@nixpkgs.nixlore.dev>
References: <546892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546892/commits/f2b17e069fa75c6b12421874fe85171be3316e57
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ct/ctx/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ct/ctx/package.nix b/pkgs/by-name/ct/ctx/package.nix
index 9c3d9f487197..3309c7e95d41 100644
--- a/pkgs/by-name/ct/ctx/package.nix
+++ b/pkgs/by-name/ct/ctx/package.nix
@@ -16,7 +16,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ctx";
-  version = "unstable-2023-09-03";
+  version = "0-unstable-2023-09-03";
 
   src = fetchgit {
     name = "ctx-source"; # because of a dash starting the directory
