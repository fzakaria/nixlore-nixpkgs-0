From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] s7: 11.5-unstable-2025-08-09 -> 11.5-unstable-2025-08-17
Date: Mon, 18 Aug 2025 01:17:41 +0000
Message-ID: <434600.patch.3e5446f6cca1@nixpkgs.nixlore.dev>
In-Reply-To: <434600@nixpkgs.nixlore.dev>
References: <434600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434600/commits/3e5446f6cca1fd126eeb36b1e23e92ee19929103
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/s7/s7/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/s7/s7/package.nix b/pkgs/by-name/s7/s7/package.nix
index aca440fc37d5..8a8e55ae5fbd 100644
--- a/pkgs/by-name/s7/s7/package.nix
+++ b/pkgs/by-name/s7/s7/package.nix
@@ -25,14 +25,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "s7";
-  version = "11.5-unstable-2025-08-09";
+  version = "11.5-unstable-2025-08-17";
 
   src = fetchFromGitLab {
     domain = "cm-gitlab.stanford.edu";
     owner = "bil";
     repo = "s7";
-    rev = "76c6f2b28cdada1e71dfbc0932df595f763e375a";
-    hash = "sha256-QB6aUF8538vd5IF8eQhYAbzU7jAxqw70RrUB1ewzY6s=";
+    rev = "4f06eecf958c59561d624503af5b7524647d953f";
+    hash = "sha256-02N7wmPbukVFD4gssNu+WuLp0B7NmYXeMLQdWXeNivo=";
   };
 
   buildInputs =
