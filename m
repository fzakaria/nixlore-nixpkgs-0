From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libpq: 18.7 -> 19.0
Date: Sun, 22 Nov 2026 17:39:09 +0000
Message-ID: <591792.patch.b43bd8cbeb78@nixpkgs.nixlore.dev>
In-Reply-To: <591792@nixpkgs.nixlore.dev>
References: <591792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591792/commits/b43bd8cbeb78fb48a0884b40c42c77148731698a
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release Notes:
https://www.postgresql.org/about/news/postgresql-19-released-3449/
---
 pkgs/servers/sql/postgresql/libpq.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/libpq.nix b/pkgs/servers/sql/postgresql/libpq.nix
index 8358071e7d70..989e0bc59028 100644
--- a/pkgs/servers/sql/postgresql/libpq.nix
+++ b/pkgs/servers/sql/postgresql/libpq.nix
@@ -40,14 +40,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libpq";
-  version = "18.7";
+  version = "19.0";
 
   src = fetchFromGitHub rec {
     owner = "postgres";
     repo = "postgres";
     # rev, not tag, on purpose: see generic.nix.
-    rev = "refs/tags/REL_18_7";
-    hash = "sha256-w4i0GEdrJBn56ZSgn/BsCe3QPAj0wZjl8odggO2cTXI=";
+    rev = "refs/tags/REL_19_0";
+    hash = "sha256-nto9w6pCC15nFiVtH7ZeZS00RxNNy85ZzjZVhqgq3Gc=";
     # rev might be "refs/tags/REL_x_y" which is not a valid tag
     meta.identifiers.purlParts = {
       type = "github";
