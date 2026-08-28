From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] db{4,5,6}: enable structuredAttrs
Date: Fri, 28 Aug 2026 09:39:55 +0000
Message-ID: <557330.patch.bcff0884c778@nixpkgs.nixlore.dev>
In-Reply-To: <557330@nixpkgs.nixlore.dev>
References: <557330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557330/commits/bcff0884c778cd8a167d94c4f042eb30b72757e7
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/db/generic.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/db/generic.nix b/pkgs/development/libraries/db/generic.nix
index b9867a030a80..367a244cee1c 100644
--- a/pkgs/development/libraries/db/generic.nix
+++ b/pkgs/development/libraries/db/generic.nix
@@ -114,6 +114,8 @@ stdenv.mkDerivation (
       make examples_c examples_cxx
     '';
 
+    __structuredAttrs = true;
+
     meta = {
       homepage = "https://www.oracle.com/database/technologies/related/berkeleydb.html";
       description = "Berkeley DB";
