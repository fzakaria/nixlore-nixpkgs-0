From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mumps: remove outdated comment
Date: Wed, 18 Nov 2026 23:01:08 +0000
Message-ID: <590142.patch.177cb62a4aeb@nixpkgs.nixlore.dev>
In-Reply-To: <590142@nixpkgs.nixlore.dev>
References: <590142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590142/commits/177cb62a4aeb9c0cb34ec3b877e9455d32446695
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

__structuredAttrs will be the new default and cannot be removed anymore.
---
 pkgs/by-name/mu/mumps/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/mu/mumps/package.nix b/pkgs/by-name/mu/mumps/package.nix
index f3f7897afb13..39444a44a5fe 100644
--- a/pkgs/by-name/mu/mumps/package.nix
+++ b/pkgs/by-name/mu/mumps/package.nix
@@ -50,10 +50,8 @@ in
 stdenv.mkDerivation (finalAttrs: {
   pname = "mumps";
   version = "5.9.1";
-  # makeFlags contain space and one should use makeFlagsArray+
-  # Setting this magic var is an optional solution
-  __structuredAttrs = true;
 
+  __structuredAttrs = true;
   strictDeps = true;
 
   src = fetchzip {
